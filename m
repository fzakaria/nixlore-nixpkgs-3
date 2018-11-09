From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bamf: 2018-02-07 -> 0.5.4
Date: Fri, 09 Nov 2018 19:12:52 +0000
Message-ID: <50052.c437464444@nixpkgs.nixlore.dev>
In-Reply-To: <50052@nixpkgs.nixlore.dev>
References: <50052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50052#issuecomment-437464444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50052&attempt_id=027a86a4-8dd5-45c6-a9f6-cdae03c1fe61)

Attempted: bamf

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/97pkwrsjc5zzlbcjl295rir64hk5dzvq-bamf-0.5.4-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97pkwrsjc5zzlbcjl295rir64hk5dzvq-bamf-0.5.4-dev/lib
patching script interpreter paths in /nix/store/97pkwrsjc5zzlbcjl295rir64hk5dzvq-bamf-0.5.4-dev
checking for references to /build in /nix/store/97pkwrsjc5zzlbcjl295rir64hk5dzvq-bamf-0.5.4-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gjxkrq32hndikbngvqx6ypm2q95lnhxd-bamf-0.5.4-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gjxkrq32hndikbngvqx6ypm2q95lnhxd-bamf-0.5.4-devdoc
checking for references to /build in /nix/store/gjxkrq32hndikbngvqx6ypm2q95lnhxd-bamf-0.5.4-devdoc...
/nix/store/mzkhfxg7qv7qdg8g4g0q94vzf2nxcdzh-bamf-0.5.4
```
