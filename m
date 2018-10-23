From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181007 -> 0.0.20181018
Date: Tue, 23 Oct 2018 09:46:47 +0000
Message-ID: <48866.c432177410@nixpkgs.nixlore.dev>
In-Reply-To: <48866@nixpkgs.nixlore.dev>
References: <48866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48866#issuecomment-432177410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48866&attempt_id=36aa4ac6-2d52-4b2f-bfea-9123e034e4e3)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018//lib/systemd'
install: creating directory '/nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018/lib  /nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018/bin
patching script interpreter paths in /nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018
/nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/jd430cw9lxmlifg1qqidl3mhwysi9fra-wireguard-tools-0.0.20181018
```
