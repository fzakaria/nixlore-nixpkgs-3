From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.3 -> 2.4
Date: Thu, 15 Mar 2018 11:04:20 +0000
Message-ID: <37090.c373339276@nixpkgs.nixlore.dev>
In-Reply-To: <37090@nixpkgs.nixlore.dev>
References: <37090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37090#issuecomment-373339276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37090&attempt_id=06708c8a-fe28-41a6-b7b9-7f04eed5a43d)

Attempted: rednotebook

Partial log (click to expand)
```
applying patch /nix/store/wq4j9cc5fsrg7fm5g2p0kk3wx65q01cm-PR-152650-2.patch
patching file Source/PlatformGTK.cmake
patching file Source/cmake/OptionsGTK.cmake
Hunk #1 succeeded at 434 (offset 10 lines).
patching file Tools/gtk/gtkdoc.py
Hunk #1 FAILED at 322.
1 out of 1 hunk FAILED -- saving rejects to file Tools/gtk/gtkdoc.py.rej
builder for '/nix/store/y69gmrqwlgljmsg6hihqckyn1ybqblvm-webkitgtk-2.18.6.drv' failed with exit code 1
cannot build derivation '/nix/store/rlpnsqqzyn3lx93gwsidvpj816gj6b0c-rednotebook-2.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rlpnsqqzyn3lx93gwsidvpj816gj6b0c-rednotebook-2.4.drv' failed
```
