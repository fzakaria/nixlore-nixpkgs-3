From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6 -> 1.8.6-20180501-git, switch to fetchFromGitHub
Date: Tue, 15 May 2018 15:41:35 +0000
Message-ID: <40415.c389214118@nixpkgs.nixlore.dev>
In-Reply-To: <40415@nixpkgs.nixlore.dev>
References: <40415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40415#issuecomment-389214118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40415&attempt_id=87cd594b-97b3-49a8-a7d2-36200de2af9f)

Attempted: uim

Partial log (click to expand)
```
shrinking /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/libexec/uim-candwin-gtk3
shrinking /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/libexec/uim-candwin-tbl-gtk3
shrinking /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/libexec/uim-candwin-horizontal-gtk3
shrinking /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/libexec/uim-candwin-qt4
gzipping man pages under /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/lib  /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/libexec  /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/bin
patching script interpreter paths in /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git
/nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git/bin/uim-m17nlib-relink-icons: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4nnnvcskcd1ns89hm73g240hnyvzw4gf-uim-1.8.6-20180501-git...
```
