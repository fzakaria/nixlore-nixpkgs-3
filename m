From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopkgs: init at 2017-12-29
Date: Wed, 14 Feb 2018 07:47:47 +0000
Message-ID: <33430.c365522403@nixpkgs.nixlore.dev>
In-Reply-To: <33430@nixpkgs.nixlore.dev>
References: <33430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33430#issuecomment-365522403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33430&attempt_id=ce812144-d53a-4a42-96d2-77b57f96e97f)

Partial log (click to expand)
```
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0w1d515ijhszirkhq4z3fc4ajj0rynz-gopkgs-unstable-2017-12-29-bin/bin
patching script interpreter paths in /nix/store/w0w1d515ijhszirkhq4z3fc4ajj0rynz-gopkgs-unstable-2017-12-29-bin
checking for references to /build in /nix/store/w0w1d515ijhszirkhq4z3fc4ajj0rynz-gopkgs-unstable-2017-12-29-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/8lyzlqbbjn10v9wcgy4i3kry62yaavr1-gopkgs-unstable-2017-12-29
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/8lyzlqbbjn10v9wcgy4i3kry62yaavr1-gopkgs-unstable-2017-12-29
checking for references to /build in /nix/store/8lyzlqbbjn10v9wcgy4i3kry62yaavr1-gopkgs-unstable-2017-12-29...
/nix/store/w0w1d515ijhszirkhq4z3fc4ajj0rynz-gopkgs-unstable-2017-12-29-bin
```
