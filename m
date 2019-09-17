From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: after upgrading to XFCE 4.14, themes no longer have effect
Date: Tue, 17 Sep 2019 18:09:59 +0000
Message-ID: <68977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68977
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.xserver.desktopManager.xfce4-14.enable = true;
```

Here you can see a light theme chosen:
![Screenshot_2019-09-17_14-01-16](https://user-images.githubusercontent.com/106511/65067201-f5270980-d953-11e9-9522-158471eafa15.png)

Next I choose a dark theme, and the only thing that changes is the CPU usage plugin. The main windows, panels, and buttons are not affected:
![Screenshot_2019-09-17_14-01-09](https://user-images.githubusercontent.com/106511/65067202-f5270980-d953-11e9-8565-1f5284f4ebf1.png)

With XFCE 4.12, all the UI becomes dark with a dark theme chosen.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68977
