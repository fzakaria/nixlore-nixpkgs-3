From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobfuse: 1.0.1-RC-Preview -> 1.0.2
Date: Mon, 07 May 2018 09:47:05 +0000
Message-ID: <40079.c387015209@nixpkgs.nixlore.dev>
In-Reply-To: <40079@nixpkgs.nixlore.dev>
References: <40079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40079#issuecomment-387015209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40079&attempt_id=6752556f-79c6-45b8-977c-d63bf986dbe7)

Attempted: blobfuse

Partial log (click to expand)
```
-- Install configuration: "Release"
-- Installing: /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2/bin/blobfuse
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2
shrinking /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2/bin/blobfuse
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2/bin
patching script interpreter paths in /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2
checking for references to /build in /nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2...
/nix/store/8qh01ba474yhsyi2iz4viswi9fla61j5-blobfuse-1.0.2
```
