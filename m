From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: screenfetch: xfconf-query missing
Date: Sun, 25 Mar 2018 15:16:09 +0000
Message-ID: <37769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37769
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[davidak@X230:~]$ screenfetch 
/nix/store/07zammlvn1dm3zr2c4rx1spaqlrjhgfr-screenFetch-2016-10-11/bin/.screenfetch-wrapped: line 2093: xfconf-query: command not found
/nix/store/07zammlvn1dm3zr2c4rx1spaqlrjhgfr-screenFetch-2016-10-11/bin/.screenfetch-wrapped: line 2093: xfconf-query: command not found
          ::::.    ':::::     ::::'           davidak@X230
          ':::::    ':::::.  ::::'            OS: NixOS 
            :::::     '::::.:::::             Kernel: x86_64 Linux 4.9.86
      .......:::::..... ::::::::              Uptime: 5d 14h 50m
     ::::::::::::::::::. ::::::    ::::.      Packages: 7362
    ::::::::::::::::::::: :::::.  .::::'      Shell: bash
           .....           ::::' :::::'       Resolution: 2646x1024
          :::::            '::' :::::'        DE: XFCE4
 ........:::::               ' :::::::::::.   WM: Xfwm4
:::::::::::::                 :::::::::::::   WM Theme: 
 ::::::::::: ..              :::::            CPU: Intel Core i5-3320M @ 4x 3.3GHz [53.0°C]
     .::::: .:::            :::::             RAM: 3143MiB / 7713MiB
    .:::::  :::::          '''''    .....    
    :::::   ':::::.  ......:::::::::::::'    
     :::     ::::::. ':::::::::::::::::'     
            .:::::::: '::::::::::            
           .::::''::::.     '::::.           
          .::::'   ::::.     '::::.          
         .::::      ::::      '::::.         
```

cc @relrod 

### Steps to reproduce

`nix run nixpkgs.screenfetch -c screenfetch`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3202.9a8344a7a72 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(davidak): `""`
 - channels(root): `"nixos-17.09, unstable, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37769
