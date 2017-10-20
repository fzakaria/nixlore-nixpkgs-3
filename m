From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam no longer works
Date: Fri, 20 Oct 2017 06:55:58 +0000
Message-ID: <30599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30599
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After updating to 18.03pre118082.00e56fbbee (Impala) steam doesn't run


### Steps to reproduce
```
andy@xps ~> steam
cp: cannot create regular file '/home/andy/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 18.03pre118082.00e56fbbee 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/1d33k248c4k72icgj4q6rxkwggvp2ghv-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/1d33k248c4k72icgj4q6rxkwggvp2ghv-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30599
