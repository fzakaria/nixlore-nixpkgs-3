From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duc: 1.4.3 -> 1.4.4
Date: Wed, 03 Oct 2018 22:30:28 +0000
Message-ID: <47824.c426825210@nixpkgs.nixlore.dev>
In-Reply-To: <47824@nixpkgs.nixlore.dev>
References: <47824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47824#issuecomment-426825210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47824&attempt_id=7461f802-5612-4853-a033-fa8939d78ad9)

Attempted: duc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4
shrinking /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4/bin/duc
gzipping man pages under /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4/bin
patching script interpreter paths in /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4
checking for references to /build in /nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4...
/nix/store/s9ks1pm7i6l51j76bbr4im2llc7fbfsf-duc-1.4.4
```
