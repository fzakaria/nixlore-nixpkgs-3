From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl_0_15: 0.15 -> 0.19
Date: Tue, 20 Mar 2018 14:41:06 +0000
Message-ID: <37453.c374622515@nixpkgs.nixlore.dev>
In-Reply-To: <37453@nixpkgs.nixlore.dev>
References: <37453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37453#issuecomment-374622515
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37453&attempt_id=09ddb7ba-8a7c-42a8-b6cb-357bbfb71966)

Attempted: isl_0_15

Partial log (click to expand)
```
make[2]: Leaving directory '/build/isl-0.19/doc'
make[1]: Leaving directory '/build/isl-0.19'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19
shrinking /nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19/lib/libisl.so.19.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19/lib
patching script interpreter paths in /nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19
checking for references to /build in /nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19...
/nix/store/lrdkqish6sxli9wsny0sfqzq6vlz12zm-isl-0.19
```
