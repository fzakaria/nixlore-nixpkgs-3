From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linuxPackages.nvidiaPackages: build each driver in a scope, expose the userspace tools without a kernel
Date: Tue, 13 Oct 2026 17:12:11 +0000
Message-ID: <570177.c6151024996@nixpkgs.nixlore.dev>
In-Reply-To: <570177@nixpkgs.nixlore.dev>
References: <570177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570177#issuecomment-6151024996
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013171211.RBrO0LTyuiYjx_Af6HkOIsRDjNV670ptISPirtyLrs0@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570177 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `851945ca7a74eb84c9ba04d3b29e355b53258a48`

---
### `x86_64-linux`

  :fast_forward: 24 packages marked as broken and skipped:

- haskellPackages.Obsidian
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-blas
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.wigner-ville-accelerate
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_390.mod

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 58 packages failed to build:

- goverlay
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.cublas
- haskellPackages.cufft
- haskellPackages.cusolver
- haskellPackages.cusparse
- haskellPackages.libnvvm
- haskellPackages.nvvm
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_340.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.beta.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.beta.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.beta.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.beta.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.beta.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc_570.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc_570.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc_570.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc_570.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc_590.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc_590.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc_590.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc_590.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_470.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_470.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_535.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_535.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_535.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_535.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.vulkan_beta.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.vulkan_beta.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.vulkan_beta.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.vulkan_beta.open)
- linuxKernel.packages.linux_zen.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.beta.open
- linuxKernel.packages.linux_zen.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.dc_570.open
- linuxKernel.packages.linux_zen.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_535.open
- linuxKernel.packages.linux_zen.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.vulkan_beta.open
- xpraWithNvenc

  :white_check_mark: 165 packages built:

- bottles
- bottles-unwrapped
- bumblebee
- gl-gsync-demo
- gwe
- haskellPackages.cuda
- libvibrant
- nvidiaPackages.beta.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.beta.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.beta.mod
- nvidiaPackages.beta.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.beta.modprobe, nvidiaPackages.vulkan_beta.modprobe)
- linuxKernel.packages.linux_6_1.nvidiaPackages.beta.open
- nvidiaPackages.beta.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.beta.persistenced, nvidiaPackages.vulkan_beta.persistenced)
- nvidiaPackages.beta.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.beta.settings, nvidiaPackages.vulkan_beta.settings)
- nvidiaPackages.bleeding_edge.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.mod
- nvidiaPackages.bleeding_edge.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.modprobe)
- linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.open
- nvidiaPackages.bleeding_edge.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.persistenced)
- nvidiaPackages.bleeding_edge.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.bleeding_edge.settings)
- nvidiaPackages.dc.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.dc.driver)
- nvidiaPackages.dc.fabricmanager (linuxKernel.packages.linux_6_1.nvidiaPackages.dc.fabricmanager)
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc.mod
- nvidiaPackages.dc.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.dc.modprobe, nvidiaPackages.legacy_580.modprobe)
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc.open (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_580.open)
- nvidiaPackages.dc.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.dc.persistenced, nvidiaPackages.legacy_580.persistenced)
- nvidiaPackages.dc_570.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.driver)
- nvidiaPackages.dc_570.fabricmanager (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.fabricmanager)
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.mod
- nvidiaPackages.dc_570.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.modprobe)
- nvidiaPackages.dc_570.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_570.persistenced)
- nvidiaPackages.dc_590.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.driver)
- nvidiaPackages.dc_590.fabricmanager (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.fabricmanager)
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.mod
- nvidiaPackages.dc_590.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.modprobe)
- linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.open
- nvidiaPackages.dc_590.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.dc_590.persistenced)
- nvidiaPackages.legacy_340.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_340.driver)
- nvidiaPackages.legacy_340.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_340.modprobe)
- nvidiaPackages.legacy_340.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_340.persistenced)
- nvidiaPackages.legacy_340.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_340.settings)
- nvidiaPackages.legacy_390.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_390.driver)
- nvidiaPackages.legacy_390.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_390.modprobe)
- nvidiaPackages.legacy_390.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_390.persistenced)
- nvidiaPackages.legacy_390.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_390.settings)
- nvidiaPackages.legacy_470.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_470.driver)
- nvidiaPackages.legacy_470.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_470.modprobe)
- nvidiaPackages.legacy_470.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_470.persistenced)
- nvidiaPackages.legacy_470.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_470.settings)
- nvidiaPackages.legacy_535.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.mod
- nvidiaPackages.legacy_535.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.modprobe)
- nvidiaPackages.legacy_535.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.persistenced)
- nvidiaPackages.legacy_535.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_535.settings)
- nvidiaPackages.legacy_580.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_580.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_580.mod
- nvidiaPackages.legacy_580.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.legacy_580.settings)
- nvidiaPackages.nvidiaDriverUnpackHook (linuxKernel.packages.linux_6_1.nvidiaPackages.nvidiaDriverUnpackHook)
- nvidiaPackages.production.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.production.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.production.mod
- nvidiaPackages.production.modprobe (linuxKernel.packages.linux_6_1.nvidiaPackages.production.modprobe)
- linuxKernel.packages.linux_6_1.nvidiaPackages.production.open
- nvidiaPackages.production.persistenced (linuxKernel.packages.linux_6_1.nvidiaPackages.production.persistenced)
- nvidiaPackages.production.settings (linuxKernel.packages.linux_6_1.nvidiaPackages.production.settings)
- nvidiaPackages.vulkan_beta.driver (linuxKernel.packages.linux_6_1.nvidiaPackages.vulkan_beta.driver)
- linuxKernel.packages.linux_6_1.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_6_1.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.beta.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc.open (linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.production.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.production.open
- linuxKernel.packages.linux_6_12.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_6_12.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.beta.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc.open (linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.production.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.production.open
- linuxKernel.packages.linux_6_18.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_6_18.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.beta.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc.open (linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc_570.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_390.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.production.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.production.open
- linuxKernel.packages.linux_6_6.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_6_6.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.dc.open (linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_7_2.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.production.mod
- linuxKernel.packages.linux_7_2.nvidiaPackages.production.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.beta.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.beta.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc.open (linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc_590.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.dc_590.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_470.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_535.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.production.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.production.open
- linuxKernel.packages.linux_xanmod.nvidiaPackages.vulkan_beta.mod
- linuxKernel.packages.linux_xanmod.nvidiaPackages.vulkan_beta.open
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.bleeding_edge.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.bleeding_edge.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.bleeding_edge.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.bleeding_edge.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.dc.open (linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_580.open, linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.dc.open, linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.legacy_580.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.legacy_580.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.production.mod (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.production.mod)
- linuxKernel.packages.linux_xanmod_latest.nvidiaPackages.production.open (linuxKernel.packages.linux_xanmod_stable.nvidiaPackages.production.open)
- linuxKernel.packages.linux_zen.nvidiaPackages.bleeding_edge.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.bleeding_edge.open
- linuxKernel.packages.linux_zen.nvidiaPackages.dc.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.dc.open (linuxKernel.packages.linux_zen.nvidiaPackages.legacy_580.open)
- linuxKernel.packages.linux_zen.nvidiaPackages.legacy_580.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.production.mod
- linuxKernel.packages.linux_zen.nvidiaPackages.production.open
- mangohud
- mangojuice
- nero-umu
- nixpkgs-manual
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- primus
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce4-sensors-plugin

---
WARNING: Some logs were not included in this report: there were too many.
