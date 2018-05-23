From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: #40929 take 2
Date: Wed, 23 May 2018 15:23:04 +0000
Message-ID: <40996.c391388358@nixpkgs.nixlore.dev>
In-Reply-To: <40996@nixpkgs.nixlore.dev>
References: <40996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40996#issuecomment-391388358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40996&attempt_id=c6f75837-2c1a-4bc7-9e65-980057263914)

Attempted: ghc

Partial log (click to expand)
```
stripping (with command strip and flags -S --keep-file-symbols) in /nix/store/8y4ijq0micdv3i71fag097x89zvc1fff-ghc-8.2.2/lib  /nix/store/8y4ijq0micdv3i71fag097x89zvc1fff-ghc-8.2.2/bin
patching script interpreter paths in /nix/store/8y4ijq0micdv3i71fag097x89zvc1fff-ghc-8.2.2
checking for references to /build in /nix/store/8y4ijq0micdv3i71fag097x89zvc1fff-ghc-8.2.2...
shrinking RPATHs of ELF executables and libraries in /nix/store/jdmc4qbaqaip067sfc03f9dm8ms0bhaq-ghc-8.2.2-doc
/nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jdmc4qbaqaip067sfc03f9dm8ms0bhaq-ghc-8.2.2-doc
/nix/store/jdmc4qbaqaip067sfc03f9dm8ms0bhaq-ghc-8.2.2-doc/share/doc/ghc/html/libraries/gen_contents_index: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jdmc4qbaqaip067sfc03f9dm8ms0bhaq-ghc-8.2.2-doc...
/nix/store/8y4ijq0micdv3i71fag097x89zvc1fff-ghc-8.2.2
```
