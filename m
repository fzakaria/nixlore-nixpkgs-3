From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] backport trezord: 2.0.19 -> 2.0.24
Date: Wed, 07 Nov 2018 08:04:22 +0000
Message-ID: <49832.c436537647@nixpkgs.nixlore.dev>
In-Reply-To: <49832@nixpkgs.nixlore.dev>
References: <49832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49832#issuecomment-436537647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49832&attempt_id=e4d915a8-3663-4da5-a2b8-19c6f92076b4)

Attempted: trezord

Partial log (click to expand)
```
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
copying path '/nix/store/jjcs9y9h6sqg0cr4g9ckbhfm29g1dl0s-python2.7-paramiko-2.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/34ag8z9fy3qrmr9ybnyakl60vdwqzldh-python2.7-pyOpenSSL-18.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qwrdbd2gib9vbdhsczh7smj8i5nr8b0i-python2.7-urllib3-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/dk059x6q2qyvkm0qhjmbsd5fkkwir20r-bazaar-2.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/b3l6bzds30wn8h376vz585lp2zy6nck2-python2.7-dulwich-0.19.6' from 'https://cache.nixos.org'...
copying path '/nix/store/zvir4jivfck970v4mpx73jv9qb6p01md-python2.7-hg-git-0.8.11' from 'https://cache.nixos.org'...
copying path '/nix/store/smd6xnip00cqr170l9f8c5ji8ycf1v0n-mercurial-4.7' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/86mll091bq2rk9ig170drfkfi54yg4fp-trezord-go-2.0.24.drv': 2 dependencies couldn't be built
error: build of '/nix/store/86mll091bq2rk9ig170drfkfi54yg4fp-trezord-go-2.0.24.drv' failed
```
