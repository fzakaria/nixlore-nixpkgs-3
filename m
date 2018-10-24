From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Wed, 24 Oct 2018 20:16:26 +0000
Message-ID: <40587.c432812137@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-432812137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40587&attempt_id=da4aff38-5d69-4c9f-b61d-f7239750bb88)

Attempted: carnix, cargo-vendor

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13
shrinking /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13/bin/cargo-vendor
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13/lib  /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13/bin
patching script interpreter paths in /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13
checking for references to /build in /nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13...
/nix/store/cax28cra2hr7f1v4q792hrjmdhv599v2-rust_carnix-0.8.9
/nix/store/rhcvc49i3wr3kfk3jk8wc3ddp4ypzxy7-rust_cargo-vendor-0.1.13
```
