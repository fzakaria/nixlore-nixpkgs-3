From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:43:00 +0000
Message-ID: <40907.c390836176@nixpkgs.nixlore.dev>
In-Reply-To: <40907@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#issuecomment-390836176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40907&attempt_id=7dd4312d-9dfc-4c85-9e6e-9fb29f4de7fa)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519//lib/systemd'
install: creating directory '/nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519/lib  /nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519/bin
patching script interpreter paths in /nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519
/nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/hkl3zlzxya4g15hscqf77fi10g4x4c5d-wireguard-tools-0.0.20180519
```
