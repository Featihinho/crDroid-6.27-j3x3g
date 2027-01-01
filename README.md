<div align="center"><img src="./.github/m3/hero-v4.svg" width="580" align="top" alt="crDroid 6.27" /><br /><img src="./.github/m3/sec-sources-v4.svg" width="580" align="top" alt="Source Repositories" /><br /><a href="https://github.com/Featihinho/android_kernel_samsung_j3x3g/tree/crDroid-6.27"><img src="./.github/m3/row-kernel-v4.svg" width="580" align="top" alt="Kernel Source (GPLv2)" /></a><br /><a href="https://github.com/Featihinho/android_device_samsung_j3x3g/tree/crDroid-6.27"><img src="./.github/m3/row-device-v4.svg" width="580" align="top" alt="Device Tree" /></a><br /><a href="https://github.com/Featihinho/android_device_samsung_sharkls-common/tree/crDroid-6.27"><img src="./.github/m3/row-common-v4.svg" width="580" align="top" alt="Common Device Tree" /></a><br /><a href="https://github.com/Featihinho/android_vendor_samsung_j3x3g/tree/crDroid-6.27"><img src="./.github/m3/row-vendor-v4.svg" width="580" align="top" alt="Vendor Blobs" /></a><br /><a href="https://github.com/Featihinho/android_vendor_sprd/tree/crDroid-6.27"><img src="./.github/m3/row-sprd-v4.svg" width="580" align="top" alt="Spreadtrum HALs &amp; Modules" /></a><br /><a href="./local_manifests/j3x3g.xml"><img src="./.github/m3/row-manifest-v4.svg" width="580" align="top" alt="Local Manifest" /></a><br /><a href="./patches/"><img src="./.github/m3/row-patches-v4.svg" width="580" align="top" alt="Source Patches" /></a><br /><a href="./apply-patches.sh"><img src="./.github/m3/row-script-v4.svg" width="580" align="top" alt="Patch Script" /></a></div>

<div align="center"><img src="./.github/m3/sec-build-v4.svg" width="580" align="top" alt="Build Instructions" /></div>
#### 1. Initialize crDroid Source
```bash
mkdir -p ~/crdroid && cd ~/crdroid
repo init -u https://github.com/crdroidandroid/android.git -b 10.0
```

#### 2. Configure Local Manifest & Sync Repositories
```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/Featihinho/crDroid-6.27-j3x3g/main/local_manifests/j3x3g.xml \
  -o .repo/local_manifests/j3x3g.xml
repo sync -c -j$(nproc) --force-sync --no-clone-bundle --no-tags
```

#### 3. Apply Required Source Patches
```bash
git clone https://github.com/Featihinho/crDroid-6.27-j3x3g.git /tmp/crDroid-6.27-j3x3g
bash /tmp/crDroid-6.27-j3x3g/apply-patches.sh "$PWD"
```

#### 4. Start the Build
```bash
source build/envsetup.sh
lunch lineage_j3x3g-userdebug
mka bacon
```
