From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.13 -> 1.14
Date: Sat, 13 Jan 2018 19:10:51 +0000
Message-ID: <33742.r88665020@nixpkgs.nixlore.dev>
In-Reply-To: <33742@nixpkgs.nixlore.dev>
References: <33742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33742#pullrequestreview-88665020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
cannot build derivation '/nix/store/15jwn7jqdyliwmy5hic69nj29r58gi3d-libiconv-osx-10.11.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wzckf1zw6q1di2ghnbml1zjvp8az9hmk-mirrors-list.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hx1ki8firp3djp4q3vx8chwv9yiim27x-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/330axkfnhnlflsm94wvi4q4ac65ncydi-openssl-1.0.2n.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yyxahhn176vp29fnaxm53bvx16yhyqij-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bphfsczrqv9fxqzmbr4nzrxywqd2s7h1-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rr14zpnb8xcv0jglyn1y96f53vd15bg8-curl-7.57.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ws9ah3ffr2y6m9acfd0kjnpblrfxk3l9-gdbm-1.14.tar.gz.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hd1wimkpdbldzhyvl8xwwg2cm0j6c1b0-gdbm-1.14.drv': 2 dependencies couldn't be built
error: build of '/nix/store/hd1wimkpdbldzhyvl8xwwg2cm0j6c1b0-gdbm-1.14.drv' failed
```
