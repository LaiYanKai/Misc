Steps to clone an SD card into a `.img` file using the smallest size possible.

# 1&emsp;Clone SD Card to Smallest Possible `.img`

Note that we will **need to shrink the SD card** to its used size first (i.e. convert all free space to unallocated space). So best to create a **backup** of the SD card before trying this. We will:
    1. Use `gparted` to shrink, 
    2. Use `dd` to create the `.img`, and finally,
    3. Restore the full size of the original SD card with `gparted`.

## 1.1&emsp;Shrink Original SD Card First 

1. Put SD card into PC.

2. If not installed, install `gparted` with:
    ```bash
        sudo apt update
        sudo apt install gparted
    ```
3. Start `gparted`:
    ```bash
        sudo gparted
    ```

4. In `gparted`, **ensure that `/dev/mmcblk0` (or wherever your SD reader is) is selected** on the top right of the window, and **not** your PC's drive (typically starts with `/dev/nvme...`.

5. In `gparted`, identify the main partition with free space on the SD card. If the SD Card is on Ubuntu Server 24.04, there should two partitions -- a tiny partition along with a much larger partition. 

6. Right-click on the much larger partition with the free space, and `Resize/Move` it.

7. Drag the bar from the right to the smallest size allowed by `gparted` (i.e. take away all the free space).

8. Select `Resize/Move` on the bottom-right to exit the dialog.

9. Click the green tick icon on the top bar to apply all operations. Wait for a few minutes while `gparted` resizes and rewrites the file system to free up space.

10. Once done, you should close `gparted`.

## 1.2&emsp;Create `.img` of SD Card

Now that the original SD card has been shrunk, we can create a streamlined `.img` file quickly (at least faster than copying the entire SD Card)

1. Get the number of bytes to copy
    
    1. Run `fdisk` and list all devices on the PC.

        ```bash
        sudo fdisk -l
        ```

    2. Look out for `/dev/mmcblk0` (assuming this is your SD card reader), and find the `Units: sectors of 1 * 512 = 512 bytes`. It is typically 512 bytes, but can be something else. This value is the **bytes per sector**.

    3. Right below, you should be able to see the other partitions on the SD card, which if there are two, they will be called `mmcblk0p1` and `mmcblk0p2`. We are interested in the last partition.

    4. On the last partition, which is `mmcblk0p2` in this case, look at the `End` column. This is the **last sector** where data is written. Suppose it is `35082239`.

    5. To copy up to and including the last sector, we need to know how many bytes to copy. Derive the bytes by adding `1` to the last sector, and multiply it by the bytes per sector. i.e. **(last-sector + 1) * bytes-per-sector**. In this example, it is `(35082239 + 1) * 512 = 17962106880`.

2. On the terminal, use `dd` to create the `.img` file, which is the image of the SD Card.

    1. Run the following, by replacing `mmcblk0` with your SD card device, and `cloned_sd.img` as the name of the image file at the current directory, and the count `17962106880` to the number of bytes to copy.

        ```bash
        sudo dd if=/dev/mmcblk0 of="cloned_sd.img" count=17962106880 status=progress iflag=count_bytes
        ```

    2. Wait for a few minutes for the `.img` file to be generated.

## 1.3&emsp;Restore Full Size of Original SD Card

1. Run `gparted` again:
    ```bash
    sudo gparted
    ```

2. Right-click the partition you resized just now, and click `Resize/Move`.

3. In the dialog, drag the edge of the partition back to the full size, and click `Resize/Move`.

4. Apply all operations by clicking the green tick icon. Wait for a few seconds.

5. Once done, close `gparted`.

6. Remove the SD card.

# 2&emsp;Flash `.img` into New SD Card and Resize

This step is required if you want to clone into another SD card.

## 2.1&emsp;Flash `.img` into New SD Card

1. Using `rpi-imager` or equivalent (Rufus / Etcher etc.), flash the SD card into a **new SD card**.

2. Once done, remove the SD card and plug it back in again.

## 2.2&emsp;Resize using `gparted`

This step makes sure that you can use the full space of the SD card. Since this is a clone of the original SD card, the steps are identical to *1.3 Restore Full Size of Original SD Card*.

1. Start `gparted`:

    ```bash
    sudo gparted
    ```

2. Right-click the partition you resized just now, and click `Resize/Move`.

3. In the dialog, drag the edge of the partition back to the full size, and click `Resize/Move`.

4. Apply all operations by clicking the green tick icon. Wait for a few seconds.

5. Once done, close `gparted`.

6. Remove the SD card.

# 3&emsp;Change Hostname

You can plug in the cloned SD card into a new Raspberry Pi. To change the hostname to `new-hostname`, start the Raspberry Pi with the cloned card, and run:

```bash
sudo hostnamectl set-hostname new-hostname
```