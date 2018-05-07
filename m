From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: remove legacy packages
Date: Mon, 07 May 2018 17:39:52 +0000
Message-ID: <40132.c387144126@nixpkgs.nixlore.dev>
In-Reply-To: <40132@nixpkgs.nixlore.dev>
References: <40132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40132#issuecomment-387144126
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40132&attempt_id=bd10bcaf-0dab-4ee6-b0e4-cc62bc9df905)

Attempted: emacs

Partial log (click to expand)
```
these paths will be fetched (40.79 MiB download, 122.98 MiB unpacked):
  /nix/store/b2vwgig80sxn022fz982wdd3plwas0p1-libselinux-2.7
  /nix/store/fz7j2k70mj105s76ky9ghagyh44zwrx9-libsepol-2.7
  /nix/store/s1195xnx1wxancppk2rdz3p5jmf5dxc5-libungif-4.1.4
  /nix/store/yqiiq0lvss5r3l4xwdkpxbmgqh0m0psl-emacs-25.3
copying path '/nix/store/s1195xnx1wxancppk2rdz3p5jmf5dxc5-libungif-4.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/fz7j2k70mj105s76ky9ghagyh44zwrx9-libsepol-2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/b2vwgig80sxn022fz982wdd3plwas0p1-libselinux-2.7' from 'https://cache.nixos.org'...
copying path '/nix/store/yqiiq0lvss5r3l4xwdkpxbmgqh0m0psl-emacs-25.3' from 'https://cache.nixos.org'...
/nix/store/yqiiq0lvss5r3l4xwdkpxbmgqh0m0psl-emacs-25.3
```
