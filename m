From: "SchrodingerZhu" <SchrodingerZhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nvidia P600 failed to work with bumblebee
Date: Sat, 02 Mar 2019 21:10:12 +0000
Message-ID: <56729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56729
X-GitHub-Login: SchrodingerZhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
optirun will return 
```
[  607.018168] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied

[  607.018196] [ERROR]Aborting because fallback start is disabled.

```
Also, when I connect HDMI, my pc detected it but failed to output.


## Neofetch info:
```
          ::::.    ':::::     ::::'           schrodinger@********* 
          ':::::    ':::::.  ::::'            ------------------ 
            :::::     '::::.:::::             OS: NixOS 19.09pre171524.81bf897e294 (Loris) x86_64 
      .......:::::..... ::::::::              Host: HP ZHAN 99 Mobile Workstation G1 
     ::::::::::::::::::. ::::::    ::::.      Kernel: 4.20.13 
    ::::::::::::::::::::: :::::.  .::::'      Uptime: 15 mins 
           .....           ::::' :::::'       Packages: 2957 (nix) 
          :::::            '::' :::::'        Shell: zsh 5.7.1 
 ........:::::               ' :::::::::::.   Resolution: 3840x2160 
:::::::::::::                 :::::::::::::   DE: KDE 
 ::::::::::: ..              :::::            WM: KWin 
     .::::: .:::            :::::             WM Theme: Breezemite 
    .:::::  :::::          '''''    .....     Theme: [KDE], deepin [GTK2/3] 
    :::::   ':::::.  ......:::::::::::::'     Icons: Papirus [KDE], breeze [GTK2/3] 
     :::     ::::::. ':::::::::::::::::'      Terminal: .konsole-wrappe 
            .:::::::: '::::::::::             CPU: Intel Xeon E-2176M (12) @ 4.400GHz 
           .::::''::::.     '::::.            GPU: Intel Device 3e94 
          .::::'   ::::.     '::::.           GPU: NVIDIA Quadro P600 Mobile 
         .::::      ::::      '::::.          Memory: 2739MiB / 32024MiB 
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.13, NixOS, 19.09pre171524.81bf897e294 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre171524.81bf897e294"`
 - channels(schrodinger): `"nixos-19.03pre169108.36f31600749, nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/home/schrodinger/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56729
