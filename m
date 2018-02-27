From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.4.0 -> 0.5.1
Date: Tue, 27 Feb 2018 05:22:56 +0000
Message-ID: <35752.c368751332@nixpkgs.nixlore.dev>
In-Reply-To: <35752@nixpkgs.nixlore.dev>
References: <35752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35752#issuecomment-368751332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35752&attempt_id=44fdc20b-cbc7-4c6e-9815-f0197d6e2450)

Partial log (click to expand)
```
 /nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install -c -m 644 chewing.pc '/nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1/lib/pkgconfig'
make[2]: Leaving directory '/tmp/nix-build-libchewing-0.5.1.drv-0/libchewing-0.5.1'
make[1]: Leaving directory '/tmp/nix-build-libchewing-0.5.1.drv-0/libchewing-0.5.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1
shrinking /nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1/lib/libchewing.so.3.3.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1/lib 
patching script interpreter paths in /nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1
checking for references to /tmp/nix-build-libchewing-0.5.1.drv-0 in /nix/store/j3cl2l9f1m6p14b5y8cf24p4hqhw9nsn-libchewing-0.5.1...
```
