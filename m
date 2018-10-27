From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.18 -> 4.19
Date: Sat, 27 Oct 2018 11:39:34 +0000
Message-ID: <49202.c433613215@nixpkgs.nixlore.dev>
In-Reply-To: <49202@nixpkgs.nixlore.dev>
References: <49202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49202#issuecomment-433613215
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49202&attempt_id=676d67c1-8392-4511-bbb6-5780f24ff686)

Attempted: iproute

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0/lib  /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0/sbin
patching script interpreter paths in /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0
checking for references to /build in /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0...
moving /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0/sbin/* to /nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ayc3l9zw6ak5hbwnfbnh4mc8s85jjgrb-iproute2-4.19.0-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ayc3l9zw6ak5hbwnfbnh4mc8s85jjgrb-iproute2-4.19.0-dev
checking for references to /build in /nix/store/ayc3l9zw6ak5hbwnfbnh4mc8s85jjgrb-iproute2-4.19.0-dev...
/nix/store/1klyh90r5rza56nch436gq6vppgzzwdm-iproute2-4.19.0
```
