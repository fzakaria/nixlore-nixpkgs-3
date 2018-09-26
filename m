From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Backport the noti package to 18.09
Date: Wed, 26 Sep 2018 17:09:04 +0000
Message-ID: <47396.c424796070@nixpkgs.nixlore.dev>
In-Reply-To: <47396@nixpkgs.nixlore.dev>
References: <47396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47396#issuecomment-424796070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47396&attempt_id=d2682e12-9dc3-4b13-94eb-741667aa5d08)

Attempted: noti

Partial log (click to expand)
```
Removing empty /nix/store/h2s7a576a810fa3cycjnnmw8wdn24s1f-noti-3.1.0/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin
shrinking /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin/bin/noti
gzipping man pages under /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin/bin
patching script interpreter paths in /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin
checking for references to /build in /nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/vkcx5vs2jdm95isf1ajhayps17z21zwk-noti-3.1.0-bin
```
