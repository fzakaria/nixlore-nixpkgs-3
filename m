From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Nuitka: 0.5.25 -> 0.6.0.4
Date: Wed, 24 Oct 2018 11:23:20 +0000
Message-ID: <48993.c432617311@nixpkgs.nixlore.dev>
In-Reply-To: <48993@nixpkgs.nixlore.dev>
References: <48993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48993#issuecomment-432617311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48993&attempt_id=65692ea9-7867-4fe8-9b8b-1d8546737375)

Attempted: python36Packages.Nuitka

Partial log (click to expand)
```
Successfully installed Nuitka-0.6.0.4
/build/Nuitka-0.6.0.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4/lib  /nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4/bin
patching script interpreter paths in /nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4
checking for references to /build in /nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4...
wrapping `/nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4/bin/nuitka3-run'...
wrapping `/nix/store/xv3hwgwpaxn4pi5ajbnhkq8w0s0n0lvk-python3.6-Nuitka-0.6.0.4/bin/nuitka3'...
```
