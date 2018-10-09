From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Tue, 09 Oct 2018 19:36:55 +0000
Message-ID: <47933.c428322825@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-428322825
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=c533b2ef-44ba-43b0-bf42-2d1cd851d047)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2
shrinking /nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2/bin/vault
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2/bin
patching script interpreter paths in /nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2
checking for references to /build in /nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2...
cannot find section .dynamic
/nix/store/yxac6svss3pfdhwc83h9qpn49mgx2d4k-vault-0.11.2
```
