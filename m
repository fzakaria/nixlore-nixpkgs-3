From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oniguruma: remove darwin install_name patch
Date: Mon, 23 Apr 2018 22:57:46 +0000
Message-ID: <39393.c383748802@nixpkgs.nixlore.dev>
In-Reply-To: <39393@nixpkgs.nixlore.dev>
References: <39393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39393#issuecomment-383748802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39393&attempt_id=76ee6b2e-332a-41ae-996f-582fea1600bc)

Attempted: oniguruma

Partial log (click to expand)
```
-- Installing: /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2/share/README.md
-- Installing: /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2/lib/pkgconfig/oniguruma.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2
shrinking /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2/lib/libonig.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2/lib
patching script interpreter paths in /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2
checking for references to /build in /nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2...
/nix/store/v8j1yh4bk663j1j4s0m2v6304zvx78l7-onig-6.8.2
```
