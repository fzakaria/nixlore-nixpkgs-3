From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.34 -> 0.35
Date: Wed, 08 Aug 2018 07:13:11 +0000
Message-ID: <44675.c411309773@nixpkgs.nixlore.dev>
In-Reply-To: <44675@nixpkgs.nixlore.dev>
References: <44675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44675#issuecomment-411309773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44675&attempt_id=09f4f1a1-c721-4bd7-8545-241ff33e4b5d)

Attempted: spice-gtk

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dsfspp9b7wmxk5rrx8pdwqb19mfrvyi6-spice-gtk-0.35/lib  /nix/store/dsfspp9b7wmxk5rrx8pdwqb19mfrvyi6-spice-gtk-0.35/bin
patching script interpreter paths in /nix/store/dsfspp9b7wmxk5rrx8pdwqb19mfrvyi6-spice-gtk-0.35
checking for references to /build in /nix/store/dsfspp9b7wmxk5rrx8pdwqb19mfrvyi6-spice-gtk-0.35...
shrinking RPATHs of ELF executables and libraries in /nix/store/v1jp28khxy0172c6cpjvqivwpqb8pxqq-spice-gtk-0.35-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v1jp28khxy0172c6cpjvqivwpqb8pxqq-spice-gtk-0.35-dev/lib
patching script interpreter paths in /nix/store/v1jp28khxy0172c6cpjvqivwpqb8pxqq-spice-gtk-0.35-dev
checking for references to /build in /nix/store/v1jp28khxy0172c6cpjvqivwpqb8pxqq-spice-gtk-0.35-dev...
/nix/store/dsfspp9b7wmxk5rrx8pdwqb19mfrvyi6-spice-gtk-0.35
```
