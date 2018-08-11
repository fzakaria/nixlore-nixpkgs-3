From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.10.3 -> 0.10.4
Date: Sat, 11 Aug 2018 13:12:53 +0000
Message-ID: <44898.c412274257@nixpkgs.nixlore.dev>
In-Reply-To: <44898@nixpkgs.nixlore.dev>
References: <44898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44898#issuecomment-412274257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44898&attempt_id=499980ba-b166-4719-aab6-0e3f77573ec3)

Attempted: vault

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4
shrinking /nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4/bin/vault
cannot find section .dynamic
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4/bin
patching script interpreter paths in /nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4
checking for references to /build in /nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4...
cannot find section .dynamic
/nix/store/2zk1kwskb5zf6fizdqaish34k61pr1hz-vault-0.10.4
```
