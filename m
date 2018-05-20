From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srtp: 2.1.0 -> 2.2.0
Date: Sun, 20 May 2018 23:47:24 +0000
Message-ID: <40849.c390522079@nixpkgs.nixlore.dev>
In-Reply-To: <40849@nixpkgs.nixlore.dev>
References: <40849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40849#issuecomment-390522079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40849&attempt_id=47d55b69-012d-48e2-bdca-de79cd487bad)

Attempted: srtp

Partial log (click to expand)
```
                ln -sfn libsrtp2.1.dylib /nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0/lib/libsrtp2.dylib; \
        fi; \
fi
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -d /nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0/lib/pkgconfig
cp ./libsrtp2.pc /nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0/lib/pkgconfig/
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0/lib
patching script interpreter paths in /nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0
/nix/store/abaf8736zn85nvyrszjnr2gz776b5z4j-libsrtp-2.2.0
```
