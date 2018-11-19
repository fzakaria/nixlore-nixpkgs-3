From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Mon, 19 Nov 2018 01:25:17 +0000
Message-ID: <50527.c439745472@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439745472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=f3d05cf0-16ed-4d31-bfb3-c28b46bbc9c4)

Attempted: glib, meson, ninja

Partial log (click to expand)
```
bootstrap complete.  rebuilding...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5iwmainsgwprzjr6lyrl62lxx73x81l1-ninja-1.8.2
shrinking /nix/store/5iwmainsgwprzjr6lyrl62lxx73x81l1-ninja-1.8.2/bin/ninja
strip is /nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5iwmainsgwprzjr6lyrl62lxx73x81l1-ninja-1.8.2/bin
patching script interpreter paths in /nix/store/5iwmainsgwprzjr6lyrl62lxx73x81l1-ninja-1.8.2
checking for references to /build/ in /nix/store/5iwmainsgwprzjr6lyrl62lxx73x81l1-ninja-1.8.2...
error: build of '/nix/store/0vb7x0jzn1gjczqnacyvrxrpc4c9qq3a-meson-0.48.2.drv' failed
```
