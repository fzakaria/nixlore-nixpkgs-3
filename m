From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screenfetch: xfconf-query missing
Date: Tue, 12 Feb 2019 13:58:21 +0000
Message-ID: <37769.c462769119@nixpkgs.nixlore.dev>
In-Reply-To: <37769@nixpkgs.nixlore.dev>
References: <37769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37769#issuecomment-462769119
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak 

I don't seem to have the issue on XFCE:

```
$ nix run nixpkgs.screenfetch -c screenfetch
Property "/Net/ThemeName" does not exist on channel "xsettings".
          ::::.    ':::::     ::::'           bebarker@host-192-168-1-12.openstacklocal
          ':::::    ':::::.  ::::'            OS: NixOS 18.09.2104.addb7f23ebc (Jellyfish)
            :::::     '::::.:::::             Kernel: x86_64 Linux 4.14.97
      .......:::::..... ::::::::              Uptime: 21h 13m
     ::::::::::::::::::. ::::::    ::::.      Packages: 1601
    ::::::::::::::::::::: :::::.  .::::'      Shell: bash 4.4.23
           .....           ::::' :::::'       Resolution: 1024x768
          :::::            '::' :::::'        DE: XFCE4
 ........:::::               ' :::::::::::.   WM: Xfwm4
:::::::::::::                 :::::::::::::   WM Theme: Default
 ::::::::::: ..              :::::            GTK Theme: 
     .::::: .:::            :::::             Icon Theme: Rodent
    .:::::  :::::          '''''    .....     Font: Sans 10
    :::::   ':::::.  ......:::::::::::::'     CPU: Intel Core (Haswell) @ 4x 2.195GHz
     :::     ::::::. ':::::::::::::::::'      GPU: cirrusdrmfb
            .:::::::: '::::::::::             RAM: 1645MiB / 32175MiB
           .::::''::::.     '::::.           
          .::::'   ::::.     '::::.          
         .::::      ::::      '::::.         

```

## Tech details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2104.addb7f23ebc (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(nixos): `""`
 - channels(root): `"nixos-18.09.2104.addb7f23ebc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
