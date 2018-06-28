From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 2.7 -> 2.7.1
Date: Thu, 28 Jun 2018 21:28:28 +0000
Message-ID: <42726.c401179003@nixpkgs.nixlore.dev>
In-Reply-To: <42726@nixpkgs.nixlore.dev>
References: <42726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42726#issuecomment-401179003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42726&attempt_id=819c17ed-ce8c-4986-ba28-9fb9593a3aaa)

Attempted: bison2

Partial log (click to expand)
```
cannot build derivation '/nix/store/fxybr3k1x88zj3qj3vl8fg5fml99cqbx-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6p1nszmdm8an5xyfvnwyzsrws8p5r3s6-perl-5.24.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6l9pha0dxvz7xlbc1wn1vr75pb51g17h-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/79fb6f8a9zi2w85imp0z2w82wghb8bcl-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mzqwqlxq83bbkina7wmzrq89s8jw19id-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9kwhmibcl141ypjisdi2j5y2cgdcmwdv-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jqdsvxa8yxdznjv84gf5wq73dky9n1nf-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/g2l21g1qcgqqlqsbmzbvsi8ml1sl0kmr-bison-2.7.1.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rczrifq965850i27prqgl3i4x0h7pnz0-bison-2.7.1.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rczrifq965850i27prqgl3i4x0h7pnz0-bison-2.7.1.drv' failed
```
