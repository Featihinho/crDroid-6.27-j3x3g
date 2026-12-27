<div align="center">
  <img src="https://i.imgur.com/BE3pE0l.png" alt="crDroid Logo" width="320" />
  <h1>crDroid v6.27</h1>
  <p><strong>Samsung Galaxy J3 (2016) — SM-J320H (<code>j3x3g</code>)</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Android-10_(Q)-43A047?style=for-the-badge&logo=android&logoColor=white" alt="Android 10" />
    <img src="https://img.shields.io/badge/Kernel-Linux_3.10.65-43A047?style=for-the-badge&logo=linux&logoColor=white" alt="Linux 3.10.65" />
    <img src="https://img.shields.io/badge/SELinux-Enforcing-43A047?style=for-the-badge&logo=linux&logoColor=white" alt="SELinux Enforcing" />
  </p>
</div>

---

### Source Repositories (`crDroid-6.27`)

| Component | Repository | Description |
| :--- | :--- | :--- |
| **Kernel Source (GPLv2)** | [ReQoRB/android_kernel_samsung_j3x3g](https://github.com/ReQoRB/android_kernel_samsung_j3x3g/tree/crDroid-6.27) | Linux 3.10.65 kernel source for `j3x3g` |
| **Device Tree** | [ReQoRB/android_device_samsung_j3x3g](https://github.com/ReQoRB/android_device_samsung_j3x3g/tree/crDroid-6.27) | Device-specific configuration (`SM-J320H`) |
| **Common Device Tree** | [ReQoRB/android_device_samsung_sharkls-common](https://github.com/ReQoRB/android_device_samsung_sharkls-common/tree/crDroid-6.27) | Shared Spreadtrum SharkLS platform tree |
| **Vendor Blobs** | [ReQoRB/android_vendor_samsung_j3x3g](https://github.com/ReQoRB/android_vendor_samsung_j3x3g/tree/crDroid-6.27) | Proprietary device binaries (`SM-J320H`) |
| **Spreadtrum HALs & Modules** | [ReQoRB/android_vendor_sprd](https://github.com/ReQoRB/android_vendor_sprd/tree/crDroid-6.27) | Spreadtrum hardware abstraction layers |
| **Manifest & Patches** | [local_manifests/j3x3g.xml](local_manifests/j3x3g.xml) • [patches/](patches) • [apply-patches.sh](apply-patches.sh) | Local manifest and 28 required upstream patches |

---

### Build Instructions

#### 1. Initialize crDroid Source
```bash
mkdir -p ~/crdroid && cd ~/crdroid
repo init -u https://github.com/crdroidandroid/android.git -b 10.0
```

#### 2. Configure Local Manifest & Sync Repositories
```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/ReQoRB/crDroid-6.27-j3x3g/main/local_manifests/j3x3g.xml \
  -o .repo/local_manifests/j3x3g.xml
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

#### 3. Apply Required Source Patches
```bash
git clone https://github.com/ReQoRB/crDroid-6.27-j3x3g.git /tmp/crDroid-6.27-j3x3g
bash /tmp/crDroid-6.27-j3x3g/apply-patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
lunch lineage_j3x3g-userdebug
mka bacon
```

> **Note:** Prebuilt release builds include lean MindTheGapps 10.0 ARM via `vendor/mindthegapps/mindthegapps.mk` (`inherit-product-if-exists`). That directory is optional when building vanilla from source.
