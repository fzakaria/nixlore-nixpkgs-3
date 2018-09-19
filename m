From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.5 -> 1.0.6
Date: Wed, 19 Sep 2018 16:38:45 +0000
Message-ID: <46903.c422872336@nixpkgs.nixlore.dev>
In-Reply-To: <46903@nixpkgs.nixlore.dev>
References: <46903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46903#issuecomment-422872336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46903&attempt_id=b08b38a0-81f5-49b2-824a-a9f806d19b71)

Attempted: brotli

Partial log (click to expand)
```
checking for references to /build in /nix/store/83cvx8yigryy1dmj0h1rl7mlm4isiy8m-brotli-1.0.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib
shrinking /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib/lib/libbrotlidec.so.1.0.6
shrinking /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib/lib/libbrotlienc.so.1.0.6
shrinking /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib/lib/libbrotlicommon.so.1.0.6
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib/lib
patching script interpreter paths in /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib
checking for references to /build in /nix/store/klyw2clvjkd95nprzdc1b214dfa2bx2s-brotli-1.0.6-lib...
/nix/store/rkipjamjm6m1zivwbv15gfhbb0m6y9z9-brotli-1.0.6
```
