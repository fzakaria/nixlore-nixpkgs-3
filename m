From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: 0.3.9 -> 0.4.0
Date: Fri, 25 May 2018 07:58:44 +0000
Message-ID: <41072.c391973802@nixpkgs.nixlore.dev>
In-Reply-To: <41072@nixpkgs.nixlore.dev>
References: <41072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41072#issuecomment-391973802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41072&attempt_id=4de6d1d8-a59f-4223-8c40-4228058fef59)

Attempted: zathura

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rpqdjbw4002nzapd3rd0xawkp4bgq7ha-zathura-djvu-0.2.8
shrinking /nix/store/rpqdjbw4002nzapd3rd0xawkp4bgq7ha-zathura-djvu-0.2.8/lib/zathura/libdjvu.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rpqdjbw4002nzapd3rd0xawkp4bgq7ha-zathura-djvu-0.2.8/lib
patching script interpreter paths in /nix/store/rpqdjbw4002nzapd3rd0xawkp4bgq7ha-zathura-djvu-0.2.8
checking for references to /build in /nix/store/rpqdjbw4002nzapd3rd0xawkp4bgq7ha-zathura-djvu-0.2.8...
building '/nix/store/wzvh5rqk2nm86kq2dm15pi4awgdwjrgv-zathura-with-plugins-0.4.0.drv'...
/nix/store/ai5kp6bbv03dhjcxv9n1g9vfj0pcr5fb-zathura-with-plugins-0.4.0
```
