From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustache-go: init at 1.0.1
Date: Tue, 31 Jul 2018 21:43:16 +0000
Message-ID: <44175.c409377722@nixpkgs.nixlore.dev>
In-Reply-To: <44175@nixpkgs.nixlore.dev>
References: <44175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44175#issuecomment-409377722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44175&attempt_id=316475a5-4762-46ae-827b-602280ba28c4)

Attempted: mustache-go

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin
shrinking /nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin/bin/mustache
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin/bin
patching script interpreter paths in /nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin
checking for references to /build in /nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/5d7syzi0f082839cn38prh6pgp41161p-mustache-go-1.0.1-bin
```
