From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: 6.6.1 -> 6.7.1
Date: Wed, 21 Mar 2018 05:57:08 +0000
Message-ID: <37534.c374840292@nixpkgs.nixlore.dev>
In-Reply-To: <37534@nixpkgs.nixlore.dev>
References: <37534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37534#issuecomment-374840292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37534&attempt_id=41827a3d-38a0-4578-884a-362f7c1f62d5)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1/share/onig/README.md
-- Installing: /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1
shrinking /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1/lib/libonig.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1/lib
patching script interpreter paths in /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1
checking for references to /build in /nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1...
/nix/store/adypaqqfpnmali0662725r7xdzgyqqh0-onig-6.7.1
```
