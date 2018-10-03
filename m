From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180918 -> 0.0.20180925
Date: Wed, 03 Oct 2018 05:15:48 +0000
Message-ID: <47703.c426514221@nixpkgs.nixlore.dev>
In-Reply-To: <47703@nixpkgs.nixlore.dev>
References: <47703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47703#issuecomment-426514221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47703&attempt_id=46408bcc-cbb3-4402-93fe-d1ad1229f756)

Attempted: wireguard-tools

Partial log (click to expand)
```
install: creating directory '/nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925//lib/systemd'
install: creating directory '/nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925//lib/systemd/system'
'systemd/wg-quick@.service' -> '/nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925//lib/systemd/system/wg-quick@.service'
post-installation fixup
gzipping man pages under /nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925/share/man/
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925/lib  /nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925/bin
patching script interpreter paths in /nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925
/nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925/bin/wg-quick: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/xk4r07r0x7m3r14kh36jpcb4rmrcmgip-wireguard-tools-0.0.20180925
```
