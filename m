From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.06.25.00 -> 2018.07.09.00
Date: Wed, 11 Jul 2018 12:33:31 +0000
Message-ID: <43343.c404152665@nixpkgs.nixlore.dev>
In-Reply-To: <43343@nixpkgs.nixlore.dev>
References: <43343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43343#issuecomment-404152665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43343&attempt_id=4c07d6a5-2ccd-4b22-80c2-83b57325fef3)

Attempted: folly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00
shrinking /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00/lib/libfollybenchmark.so.57.0.0
shrinking /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00/lib/libfolly.so.57.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00/lib
patching script interpreter paths in /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00
checking for references to /build in /nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00...
/nix/store/9nas79vi2723ix20yzs3a238cc01rlbd-folly-2018.07.09.00
```
