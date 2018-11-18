From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stripe: 2.6.0 -> 2.10.1
Date: Sun, 18 Nov 2018 16:05:49 +0000
Message-ID: <50602.c439703876@nixpkgs.nixlore.dev>
In-Reply-To: <50602@nixpkgs.nixlore.dev>
References: <50602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50602#issuecomment-439703876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50602&attempt_id=75d01ddb-01f9-4290-a7ca-c342b99443e8)

Attempted: python36Packages.stripe

Partial log (click to expand)
```
Installing collected packages: stripe
Successfully installed stripe-2.10.1
/build/stripe-2.10.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lklri9r97yf7bqcmdpgdhjpm7axz4qvx-python3.6-stripe-2.10.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lklri9r97yf7bqcmdpgdhjpm7axz4qvx-python3.6-stripe-2.10.1/lib
patching script interpreter paths in /nix/store/lklri9r97yf7bqcmdpgdhjpm7axz4qvx-python3.6-stripe-2.10.1
checking for references to /build in /nix/store/lklri9r97yf7bqcmdpgdhjpm7axz4qvx-python3.6-stripe-2.10.1...
/nix/store/lklri9r97yf7bqcmdpgdhjpm7axz4qvx-python3.6-stripe-2.10.1
```
