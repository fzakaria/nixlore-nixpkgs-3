From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Fix #30902
Date: Mon, 12 Mar 2018 22:56:01 +0000
Message-ID: <34444.c372489864@nixpkgs.nixlore.dev>
In-Reply-To: <34444@nixpkgs.nixlore.dev>
References: <34444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34444#issuecomment-372489864
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34444&attempt_id=f7d1b342-40a5-4d74-9cf6-9da9bc55f167)

Attempted: nethack, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: ceph, dvdisaster, robo3t

Partial log (click to expand)
```
these paths will be fetched (1.33 MiB download, 3.83 MiB unpacked):
  /nix/store/3yy6nwdm130491ns086ivz7nd1k62c0d-less-530
  /nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0
copying path '/nix/store/3yy6nwdm130491ns086ivz7nd1k62c0d-less-530' from 'https://cache.nixos.org'...
copying path '/nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0' from 'https://cache.nixos.org'...
/nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0
/nix/store/0igxxngigjgfkgg3cw547n92b8bpg6b1-stdenv-darwin
```
