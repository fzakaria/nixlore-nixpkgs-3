From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efivar: 35 -> 36
Date: Tue, 19 Jun 2018 23:07:34 +0000
Message-ID: <42282.c398573617@nixpkgs.nixlore.dev>
In-Reply-To: <42282@nixpkgs.nixlore.dev>
References: <42282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42282#issuecomment-398573617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42282&attempt_id=fd2d6665-d9e1-430e-9a87-cb712de7d697)

Attempted: efivar

Partial log (click to expand)
```
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gpcbnqb4nfd6bfrnll6a4yq27k9vzpnj-efivar-36-dev/lib
patching script interpreter paths in /nix/store/gpcbnqb4nfd6bfrnll6a4yq27k9vzpnj-efivar-36-dev
checking for references to /build in /nix/store/gpcbnqb4nfd6bfrnll6a4yq27k9vzpnj-efivar-36-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/csvwf6i2gimsm53gjqcd2v59g9y9yf3j-efivar-36-man
gzipping man pages under /nix/store/csvwf6i2gimsm53gjqcd2v59g9y9yf3j-efivar-36-man/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/csvwf6i2gimsm53gjqcd2v59g9y9yf3j-efivar-36-man
checking for references to /build in /nix/store/csvwf6i2gimsm53gjqcd2v59g9y9yf3j-efivar-36-man...
/nix/store/zjlqkarp3dxsiqf63n91l7lapkrgkbj7-efivar-36-bin
```
