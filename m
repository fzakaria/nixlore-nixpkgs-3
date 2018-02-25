From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstrap: 1.0.1 -> 1.1.1
Date: Sun, 25 Feb 2018 22:30:15 +0000
Message-ID: <35586.c368351270@nixpkgs.nixlore.dev>
In-Reply-To: <35586@nixpkgs.nixlore.dev>
References: <35586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35586#issuecomment-368351270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35586&attempt_id=a0747a98-3c20-480b-86f1-4e0979054941)

Partial log (click to expand)
```
/private/tmp/nix-build-certstrap-1.1.1.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2l219r9pk5z9396ihnzpxj37dh8qrk9n-certstrap-1.1.1-bin/bin
patching script interpreter paths in /nix/store/2l219r9pk5z9396ihnzpxj37dh8qrk9n-certstrap-1.1.1-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/75kqfn3bgjzpfks3ar6ai6xp080h8njy-certstrap-1.1.1
/nix/store/75kqfn3bgjzpfks3ar6ai6xp080h8njy-certstrap-1.1.1/share/go/src/github.com/square/certstrap/test: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/75kqfn3bgjzpfks3ar6ai6xp080h8njy-certstrap-1.1.1/share/go/src/github.com/square/certstrap/build: interpreter directive changed from "/bin/bash -e" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash -e"
/nix/store/2l219r9pk5z9396ihnzpxj37dh8qrk9n-certstrap-1.1.1-bin
```
