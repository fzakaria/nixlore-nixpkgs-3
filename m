From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: 2.7.4 -> 3.0.0
Date: Sun, 01 Apr 2018 15:12:58 +0000
Message-ID: <38275.c377793428@nixpkgs.nixlore.dev>
In-Reply-To: <38275@nixpkgs.nixlore.dev>
References: <38275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38275#issuecomment-377793428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38275&attempt_id=80a9c1a7-5b2c-4202-896b-012c394e321d)

Attempted: libamqpcpp

Partial log (click to expand)
```
ln -r -s -f /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0 /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib/libamqpcpp.so
ln -r -s -f /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib/libamqpcpp.a.3.0.0 /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib/libamqpcpp.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0
shrinking /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib/libamqpcpp.so.3.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0/lib
patching script interpreter paths in /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0
checking for references to /build in /nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0...
/nix/store/scsxhwya9q8i58bi900mr602s3nvmppg-libamqpcpp-3.0.0
```
