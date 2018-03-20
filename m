From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 1.5.4 -> 2.1.0
Date: Tue, 20 Mar 2018 19:45:38 +0000
Message-ID: <37483.c374732080@nixpkgs.nixlore.dev>
In-Reply-To: <37483@nixpkgs.nixlore.dev>
References: <37483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37483#issuecomment-374732080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37483&attempt_id=5586442d-07c7-452f-b549-b75d2651a576)

Attempted: srtp

Partial log (click to expand)
```
                ln -sfn libsrtp2.1.dylib /nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0/lib/libsrtp2.dylib; \
        fi; \
fi
/nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -d /nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0/lib/pkgconfig/
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0/lib
patching script interpreter paths in /nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0
/nix/store/zbpqr0h59vypap8c2xpbj0whzk73qsyj-libsrtp-2.1.0
```
