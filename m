From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dia: hard to read captions using defaults
Date: Tue, 03 Jul 2018 07:56:18 +0000
Message-ID: <42906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42906
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One would expect to be able to read the text "Transaction File" more easily in a default installation of `nixos.dia`.

![screenshot_20180703_095337](https://user-images.githubusercontent.com/34454443/42206305-06d467d0-7ea7-11e8-8b74-be180622bebb.png)

```
** (dia:32342): WARNING **: Invalid borders specified for theme pixmap:
        /run/current-system/sw/share/themes/Breeze/gtk-2.0/../assets/line-h.png,
borders don't fit within the image
```

### Steps to reproduce
I did not configure any themes in a special way. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.git.2f06e04 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42906
