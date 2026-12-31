# Xiaomi Redmi 5A (`xiaomi-riva`)

Snapdragon 425 (MSM8917), 2 GB RAM, Adreno 308, 720x1280 panel. 64-bit
(aarch64). Uses the generic postmarketOS port `qcom-msm89x7`
(`linux-postmarketos-qcom-msm89x7`), started by
[lk2nd](https://github.com/msm8916-mainline/lk2nd) from the `boot`
partition. Cheip OS lives on `userdata`.

Status: `port` (initial bring-up).

## Install

```sh
fastboot flash boot lk2nd-msm8952.img
fastboot reboot                    # hold Volume Down: lk2nd menu
fastboot flash userdata xiaomi-riva.img
fastboot reboot
```
