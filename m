From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsurf.buildsystem: 1.5 -> 1.6
Date: Wed, 21 Mar 2018 02:49:29 +0000
Message-ID: <37520.c374820574@nixpkgs.nixlore.dev>
In-Reply-To: <37520@nixpkgs.nixlore.dev>
References: <37520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37520#issuecomment-374820574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37520&attempt_id=beb1b73e-8228-46f8-9d0c-80dc88278bc1)

Attempted: netsurf.buildsystem

Partial log (click to expand)
```
for C in jenkins-build.sh; do \
	cp citools/$C /nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6/share/netsurf-buildsystem/citools/; \
done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6
/nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6/share/netsurf-buildsystem/citools/jenkins-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6...
/nix/store/lj5mg548lrs16f15nqf8c09hfdllg1xl-netsurf-buildsystem-1.6
```
