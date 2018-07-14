From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.11.0 -> 0.11.1
Date: Sat, 14 Jul 2018 18:58:50 +0000
Message-ID: <43516.c405043101@nixpkgs.nixlore.dev>
In-Reply-To: <43516@nixpkgs.nixlore.dev>
References: <43516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43516#issuecomment-405043101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43516&attempt_id=26c58f26-9595-4bf2-bab1-8d2a67963abe)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin
shrinking /nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin/bin/terraform-provider-ibm_v0.11.1
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin/bin
patching script interpreter paths in /nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin
checking for references to /build in /nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin...
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
/nix/store/w0wbscr7pkh65z1hnyhsqjg35d9ld711-terraform-provider-ibm-0.11.1-bin
```
