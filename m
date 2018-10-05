From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Fri, 05 Oct 2018 21:37:33 +0000
Message-ID: <47933.c427505907@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-427505907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=042ee613-ce73-4a8d-bdb5-71891337e55f)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2
shrinking /nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2/bin/vault
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2/bin
patching script interpreter paths in /nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2
checking for references to /build in /nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2...
cannot find section .dynamic
/nix/store/9wz4ylylg96sfw1nwyg7r4nlsc9c9qi4-vault-0.11.2
```
