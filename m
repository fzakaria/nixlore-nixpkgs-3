From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Wed, 18 Jul 2018 08:24:21 +0000
Message-ID: <43723.c405851393@nixpkgs.nixlore.dev>
In-Reply-To: <43723@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#issuecomment-405851393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43723&attempt_id=0c8de2b2-ee7d-4c00-b41e-d2a7e970b0ea)

Attempted: pythonPackages.image-match, python3Packages.image-match

Partial log (click to expand)
```
Successfully installed image-match-1.1.2
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k6whvmybmf3ijnacgqbdldc56r9yakf5-python3.6-image-match-1.1.2
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k6whvmybmf3ijnacgqbdldc56r9yakf5-python3.6-image-match-1.1.2/lib
patching script interpreter paths in /nix/store/k6whvmybmf3ijnacgqbdldc56r9yakf5-python3.6-image-match-1.1.2
checking for references to /build in /nix/store/k6whvmybmf3ijnacgqbdldc56r9yakf5-python3.6-image-match-1.1.2...
/nix/store/4ymx0ysdvlpph3mh7zmx0p4j398q51b0-python2.7-image-match-1.1.2
/nix/store/k6whvmybmf3ijnacgqbdldc56r9yakf5-python3.6-image-match-1.1.2
```
