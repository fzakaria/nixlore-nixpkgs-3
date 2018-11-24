From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: Provide apparmor_parser
Date: Sat, 24 Nov 2018 14:46:58 +0000
Message-ID: <50831.c441373004@nixpkgs.nixlore.dev>
In-Reply-To: <50831@nixpkgs.nixlore.dev>
References: <50831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50831#issuecomment-441373004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50831&attempt_id=91bf5d03-dc75-4b98-99f7-1da84d08d101)

Attempted: lxd

Partial log (click to expand)
```
shrinking /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin/bin/fuidshift
shrinking /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin/bin/lxd-p2c
shrinking /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin/bin/lxd-benchmark
shrinking /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin/bin/.lxd-wrapped
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin/bin
patching script interpreter paths in /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin
checking for references to /build in /nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/nbfxnjnwxp0wrka513dsja2fiif0k0h2-lxd-3.0.2-bin
```
