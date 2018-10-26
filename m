From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Fri, 26 Oct 2018 16:01:40 +0000
Message-ID: <40587.c433458003@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-433458003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40587&attempt_id=92107b5b-3ac3-43ab-a272-498be4fd8b33)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13
shrinking /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13/lib  /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13...
/nix/store/8gldm5yzpjwy2hq0n4d72y52jc5sqj21-rust_carnix-0.8.11
/nix/store/82c71cxwn28krilvmimp9h586ssm9s1l-rust_cargo-vendor-0.1.13
```
