From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: 2.2 -> 2.7
Date: Sun, 07 Oct 2018 22:36:32 +0000
Message-ID: <48024.c427693121@nixpkgs.nixlore.dev>
In-Reply-To: <48024@nixpkgs.nixlore.dev>
References: <48024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48024#issuecomment-427693121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48024&attempt_id=db644627-2bbb-4bfd-bdc6-1a848b3c6dcf)

Attempted: nsjail

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7
shrinking /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7/bin/nsjail
gzipping man pages under /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7/bin
patching script interpreter paths in /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7
checking for references to /build in /nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7...
/nix/store/36j6551f7xggf5aw77sfkwcidwgy1ppx-nsjail-2.7
```
