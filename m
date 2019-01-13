From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: fix cross-compilation
Date: Sun, 13 Jan 2019 10:11:04 +0000
Message-ID: <53450.c453817220@nixpkgs.nixlore.dev>
In-Reply-To: <53450@nixpkgs.nixlore.dev>
References: <53450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53450#issuecomment-453817220
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/k2gsj607cl4dcmgi60n17vcsmh17gqar-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-ld: ../libopenblasp-r0.3.4.a(saxpy.o): Relocations in generic ELF (EM: 62)
/nix/store/k2gsj607cl4dcmgi60n17vcsmh17gqar-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-ld: ../libopenblasp-r0.3.4.a(saxpy.o): Relocations in generic ELF (EM: 62)
../libopenblasp-r0.3.4.a: error adding symbols: File in wrong format
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:134: sblat1] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:124: tests] Error 2
```
