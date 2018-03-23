From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Fri, 23 Mar 2018 23:32:46 +0000
Message-ID: <37337.c375824798@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-375824798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=435d0068-abe2-4a09-b122-89804493d04d)

Attempted: libatomic_ops, nethack, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: ceph, dvdisaster, pharo, pond, robo3t

Partial log (click to expand)
```


these paths will be fetched (1.30 MiB download, 4.27 MiB unpacked):
  /nix/store/lkr75zqx0yjmaskmf1pxfmc4g84fy02q-libatomic_ops-7.6.2
  /nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0
copying path '/nix/store/lkr75zqx0yjmaskmf1pxfmc4g84fy02q-libatomic_ops-7.6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0' from 'https://cache.nixos.org'...
/nix/store/lkr75zqx0yjmaskmf1pxfmc4g84fy02q-libatomic_ops-7.6.2
/nix/store/z1v51i8zviwij91nfgrn86103nbs8ik2-nethack-3.6.0
/nix/store/0igxxngigjgfkgg3cw547n92b8bpg6b1-stdenv-darwin
```
