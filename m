From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: 22.5.0 -> 22.5.1
Date: Sun, 25 Feb 2018 10:26:14 +0000
Message-ID: <35524.c368298473@nixpkgs.nixlore.dev>
In-Reply-To: <35524@nixpkgs.nixlore.dev>
References: <35524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35524#issuecomment-368298473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35524&attempt_id=43ef633f-a887-498f-af1d-b4e2b14493b8)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1
gzipping man pages under /nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1/bin 
patching script interpreter paths in /nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1
/nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1/bin/autojump-share: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1/bin/autojump: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-autojump-22.5.1.drv-0 in /nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1...
/nix/store/n0yam2ap6hybrq3s73fjaz8q4lbhkplz-autojump-22.5.1
```
