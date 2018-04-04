From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] lib: Fix #30902 on 18.03
Date: Wed, 04 Apr 2018 19:48:49 +0000
Message-ID: <37337.c378723235@nixpkgs.nixlore.dev>
In-Reply-To: <37337@nixpkgs.nixlore.dev>
References: <37337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37337#issuecomment-378723235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37337&attempt_id=6ddbbeb7-d2a3-475b-b774-0d6c04d2381a)

Attempted: libatomic_ops, nethack, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: ceph, dvdisaster, pharo, pond, robo3t

Partial log (click to expand)
```
copying path '/nix/store/phyxz4bwwfvwm2pcbsz0f3zqslskpc3b-nethack-3.6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qzbvvjrkbcqczzdqdr2d7ljzk07cmd9f-cctools-binutils-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/wxylzk7s2wk0ggldclcsp4b7dm018lj9-cctools-binutils-darwin-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/37kz84yvl7mc4hi7ys7wfcsd2brrdhg1-llvm-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2vk76kbkb0n1fqwwnppml0qb98j13h1k-clang-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hdbr6240s17l7slgljd5n0ylpl0kjb4s-clang-wrapper-5.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/7fnmwp4j7w47hyc1is140mfpminkpdql-stdenv-darwin' from 'https://cache.nixos.org'...
/nix/store/877d5gk4mzgw8q22nzwx40g502f5ri5b-libatomic_ops-7.6.2
/nix/store/phyxz4bwwfvwm2pcbsz0f3zqslskpc3b-nethack-3.6.0
/nix/store/7fnmwp4j7w47hyc1is140mfpminkpdql-stdenv-darwin
```
