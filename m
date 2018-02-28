From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspecfun: 0.4 -> 0.5.3
Date: Wed, 28 Feb 2018 09:43:54 +0000
Message-ID: <35942.c369183799@nixpkgs.nixlore.dev>
In-Reply-To: <35942@nixpkgs.nixlore.dev>
References: <35942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35942#issuecomment-369183799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35942&attempt_id=effbe643-c9ce-488b-81dd-0339fc37076c)

Partial log (click to expand)
```
cp -a libopenspecfun.a /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3/lib/
cp -a Faddeeva/Faddeeva.h /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3
shrinking /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3/lib/libopenspecfun.so.1.3
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3/lib
patching script interpreter paths in /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3
checking for references to /build in /nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3...
/nix/store/5yssi5n0hqlqbqiys94vym6ijvfg1fm3-openspecfun-0.5.3
```
