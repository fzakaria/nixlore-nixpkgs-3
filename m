From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg{,-full}: 3.4.3 -> 3.4.4 (18.03 backport)
Date: Sat, 04 Aug 2018 10:39:47 +0000
Message-ID: <44448.c410440667@nixpkgs.nixlore.dev>
In-Reply-To: <44448@nixpkgs.nixlore.dev>
References: <44448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44448#issuecomment-410440667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44448&attempt_id=87bc8da9-99ff-49d7-9187-0d183dc261b5)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/dvaffxb23d0m6nmlyxnib6jfifyh0gql-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dvaffxb23d0m6nmlyxnib6jfifyh0gql-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/dvaffxb23d0m6nmlyxnib6jfifyh0gql-ffmpeg-3.4.4-man...
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
Moving /nix/store/b6yvnayrav2klql3xjlkshjkacmjsmr4-ffmpeg-3.4.4/bin to /nix/store/n09w70ijxgdf49ggrqj3ajn0ccafyfwy-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/b6yvnayrav2klql3xjlkshjkacmjsmr4-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/b6yvnayrav2klql3xjlkshjkacmjsmr4-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/h77ka6q570sb97s9fksmnj91anhmq0fb-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/b6yvnayrav2klql3xjlkshjkacmjsmr4-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/n09w70ijxgdf49ggrqj3ajn0ccafyfwy-ffmpeg-3.4.4-bin
```
