From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sat, 19 May 2018 21:54:21 +0000
Message-ID: <40575.c390435198@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-390435198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=e18f9d6e-d1ef-4c09-a2aa-d600ec884d63)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2
shrinking /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2/bin/cargo-install-update-config
shrinking /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2/lib/cargo-update/build_script_build
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2/lib  /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2
checking for references to /build in /nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2...
/nix/store/z2jk8ppzvqkxk2m202amvdbrv4cc9wxk-cargo-update-1.5.2
```
