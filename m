From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.42.1_=E2=86=92_0.43.0?=
Date: Wed, 11 Oct 2017 12:25:16 +0000
Message-ID: <30303.c335792423@nixpkgs.nixlore.dev>
In-Reply-To: <30303@nixpkgs.nixlore.dev>
References: <30303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30303#issuecomment-335792423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following packages fail to build (likely unrelated to this change):

```
error: build of '/nix/store/0ria2x5fzfwiqyc8z7f9dqsppgb1yw51-lisp-cl-fuse-20160318-git.drv', '/nix/store/gvgg96g44y2c115nkxv5wvg69pjair8y-disorderfs-0.5.1.drv', '/nix/store/hrjnsp79xd0gaypdpd9f2j9hzqivj7xp-fwupd-0.9.6.drv', '/nix/store/ic5nmvv4ydyr41nzv079lwaniv6jdpmv-lisp-query-fs-20160531-git.drv', '/nix/store/j645k7krz9ng37bnqhdvx3nsccwb3pzy-lisp-cl-fuse-meta-fs-20150608-git.drv', '/nix/store/jndyq9sbgj2xkb0xddbqn1fvxqgmrjcz-gjay-0.3.2.drv', '/nix/store/pn6xdwd9fml9i9266vlhd8hilhlpb4c6-backintime-qt4-1.1.12.drv', '/nix/store/rbqhfqpzycsyq17ngrxppjczxmc9wizy-ori-0.8.1.drv' failed
```
