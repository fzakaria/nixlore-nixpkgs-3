From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:26:54 +0000
Message-ID: <50835.c440291613@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440291613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=e4f5e0cc-987d-4465-bd36-286d0b4049f2)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin
shrinking /nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin
checking for references to /build in /nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/slf0q9c6w1w47gp1f53hxn789if7y4lm-blsd-2017-07-27-bin
/nix/store/qzym5lab4gd51hrjsgbwac0yxdviy9y8-go-1.11
```
