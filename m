From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream: 0.10.6 -> 0.11.8 (and add appstream-qt)
Date: Thu, 22 Feb 2018 03:48:58 +0000
Message-ID: <35308.c367558964@nixpkgs.nixlore.dev>
In-Reply-To: <35308@nixpkgs.nixlore.dev>
References: <35308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35308#issuecomment-367558964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35308&attempt_id=581e87f6-0ad5-45ee-ad68-1b28bdd3de3d)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8
shrinking /nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8/lib/libAppStreamQt.so.0.11.8
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8/lib 
patching script interpreter paths in /nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8
/nix/store/myhavkgb90bbvncibw4jkvbr30zqflyc-appstream-0.11.8
checking for references to /tmp/nix-build-appstream-qt-0.11.8.drv-0 in /nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8...
/nix/store/zpnhc075dqwrbc7zxnjx0j8w9j59iz7k-appstream-qt-0.11.8
postPatchMkspecs
postPatchMkspecs
```
