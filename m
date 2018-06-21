From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 11:24:16 +0000
Message-ID: <42324.c399070516@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-399070516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42324&attempt_id=2c492d37-0333-42d6-832a-bf37db712c2c)

Attempted: libselinux, libsepol, pcsclite, volume_key

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g4hpgs3iv5hbiqw6ypl326nl101xkm2l-volume_key-0.3.10-py
shrinking /nix/store/g4hpgs3iv5hbiqw6ypl326nl101xkm2l-volume_key-0.3.10-py/lib/python2.7/site-packages/_volume_key.so
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4hpgs3iv5hbiqw6ypl326nl101xkm2l-volume_key-0.3.10-py/lib
patching script interpreter paths in /nix/store/g4hpgs3iv5hbiqw6ypl326nl101xkm2l-volume_key-0.3.10-py
checking for references to /build in /nix/store/g4hpgs3iv5hbiqw6ypl326nl101xkm2l-volume_key-0.3.10-py...
/nix/store/kiw81q3sgb9any3da0zzmg411xc3945j-libselinux-2.7-bin
/nix/store/jhz5wla94wmk4blwzfgxjdpv0fq3ihbj-libsepol-2.7-bin
/nix/store/fzqsm1d7hv8c31chyy3cy7qbgpxwjvjf-pcsclite-1.8.23-bin
/nix/store/gc70slmykpx5w2aymg35k5qfg8b4ljsj-volume_key-0.3.10
```
