From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uftp: 4.9.5 -> 4.9.6
Date: Fri, 20 Apr 2018 05:53:25 +0000
Message-ID: <39188.c382986250@nixpkgs.nixlore.dev>
In-Reply-To: <39188@nixpkgs.nixlore.dev>
References: <39188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39188#issuecomment-382986250
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39188&attempt_id=eb5946a2-46bd-4393-aaf0-e33c4d8834af)

Attempted: uftp

Partial log (click to expand)
```
clang  -g -Wall -DHAS_GETIFADDRS   -o uftp_keymgt uftp_keymgt.o uftp_common.o encrypt_openssl.o -lc -lm -lcrypto
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap94z98h6gim4y4wck9rypip2482vqv0-uftp-4.9.6/bin
patching script interpreter paths in /nix/store/ap94z98h6gim4y4wck9rypip2482vqv0-uftp-4.9.6
gzipping man pages under /nix/store/0dhzm6damndwfmc3shpzykhx6sn2k8x8-uftp-4.9.6-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0dhzm6damndwfmc3shpzykhx6sn2k8x8-uftp-4.9.6-man
/nix/store/ap94z98h6gim4y4wck9rypip2482vqv0-uftp-4.9.6
```
