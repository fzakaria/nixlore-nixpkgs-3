From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: init at 1.9.2
Date: Sun, 29 Jul 2018 17:50:23 +0000
Message-ID: <44205.c408693997@nixpkgs.nixlore.dev>
In-Reply-To: <44205@nixpkgs.nixlore.dev>
References: <44205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44205#issuecomment-408693997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44205&attempt_id=b903e005-5f79-4f32-a243-77a62da544e4)

Attempted: golangci-lint

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin
shrinking /nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin/bin/golangci-lint
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin/bin
patching script interpreter paths in /nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin
checking for references to /build in /nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/lipf87pvpigr7fby27nljv6x2vsd4xj2-golangci-lint-1.9.2-bin
```
