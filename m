From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Sun, 18 Mar 2018 18:22:39 +0000
Message-ID: <37337.c374027812@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-374027812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=7ffb294e-5c8d-479c-aa08-7e975b5f12e8)

Attempted: nethack, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: ceph, dvdisaster, pharo, pond, robo3t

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
