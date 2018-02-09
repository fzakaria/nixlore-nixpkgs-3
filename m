From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figlet: simplify, enable tests, fix for cross and musl
Date: Fri, 09 Feb 2018 19:27:15 +0000
Message-ID: <34776.c364536027@nixpkgs.nixlore.dev>
In-Reply-To: <34776@nixpkgs.nixlore.dev>
References: <34776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34776#issuecomment-364536027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34776&attempt_id=c4c792fe-594c-404a-b72f-3d9144ecbf5a)

Partial log (click to expand)
```
shrinking /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/bin/chkfont
shrinking /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/bin/figlet
gzipping man pages under /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/bin
patching script interpreter paths in /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5
/nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/bin/showfigfonts: interpreter directive changed from "/bin/sh -" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh -"
/nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5/bin/figlist: interpreter directive changed from "/bin/sh -" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh -"
checking for references to /build in /nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5...
/nix/store/yg15zq7crqwb5dh0qarq2bmh11cs10bd-figlet-2.2.5
```
