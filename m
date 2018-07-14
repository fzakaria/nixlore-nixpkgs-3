From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-provider-ibm: 0.11.0 -> 0.11.1
Date: Sat, 14 Jul 2018 18:59:12 +0000
Message-ID: <43516.c405043119@nixpkgs.nixlore.dev>
In-Reply-To: <43516@nixpkgs.nixlore.dev>
References: <43516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43516#issuecomment-405043119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43516&attempt_id=92784c19-f4a7-43cb-8598-cd3ee62131dd)

Attempted: terraform-provider-ibm

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin
shrinking /nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin/bin/terraform-provider-ibm_v0.11.1
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin/bin
patching script interpreter paths in /nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin
checking for references to /build in /nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin...
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
/nix/store/7pkjgr3mln7r48vnbv7a7q8zx2b4a4fp-terraform-provider-ibm-0.11.1-bin
```
