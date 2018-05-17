From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes cargo-edit
Date: Thu, 17 May 2018 02:14:47 +0000
Message-ID: <39348.c389722585@nixpkgs.nixlore.dev>
In-Reply-To: <39348@nixpkgs.nixlore.dev>
References: <39348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39348#issuecomment-389722585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39348&attempt_id=7b7d15f3-c60d-41f9-a8e1-1acc74f2ad5b)

Attempted: cargo-edit

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0
shrinking /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0/bin/cargo-upgrade
shrinking /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0/bin/cargo-rm
shrinking /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0/bin/cargo-add
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0/lib  /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0/bin
patching script interpreter paths in /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0
checking for references to /build in /nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0...
/nix/store/qc60bhz69zm5vjr4kjl37inzfmcy25np-cargo-edit-0.2.0
```
