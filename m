From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polkit popup appears after adjusting brightness in xfce
Date: Sat, 11 Jan 2020 04:43:15 +0000
Message-ID: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems an update of the last few days made it that after I adjust brightness on my Thinkpad with Fn-Home/End (brightness adjustment works), a policykit popup appears prompting for my password.

It says:

> **Authentication is needed to run `/nix/store/4psml7gxvbvdbm709f8ncvd7l9z6203-xfce-power-manager-1.4.4/sbin/xfpm-power-backlight-helper' as the super user**

I'm using i3 with xfce.

**Expected behavior**
No popup.

**Screenshots**
![image](https://user-images.githubusercontent.com/399535/72198910-003b0380-3435-11ea-94d4-9f3b659cd878.png)

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1815.caad1a78c47 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1815.caad1a78c47, nixos-hardware, unstable-20.03pre207249.7e8454fb856"`
 - channels(niklas): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77485
