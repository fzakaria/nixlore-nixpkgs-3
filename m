From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: libcap.so not found
Date: Sat, 08 Jul 2017 18:15:18 +0000
Message-ID: <27242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27242
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm getting this error from wine:

    err:module:load_builtin_dll failed to load .so lib for builtin L"winebus.sys": libcap.so.2: cannot open shared object file: No such file or directory

The only references of this error on the internet are in #nixos IRC so I guess it's a problem with our package. I tried wine (winWow) on both stable and staging channel but the error is present regardless.

### Steps to reproduce
It seem to happen when running any Unreal Engine game.

## Technical details
NixOS 17.09pre110425.05aa2a58db

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27242
