From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Fri, 12 Oct 2018 10:38:43 +0000
Message-ID: <48173.c429283218@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-429283218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=acac5911-5db7-4ee4-bc17-9fab27b23895)

Attempted: valgrind-light

Partial log (click to expand)
```
cannot build derivation '/nix/store/8prj0pvawaq8p6mkqmflv96wf9da1drf-python-2.7.15.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/9h4xcipbcin3wik4pplnzmpfw4lsyrri-libtool-2.4.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/bgyf6f185wzcd026wp688fpdzxa998jq-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3fqfd6y2vy908dnvr7x9s9rd9bd7f405-valgrind-3.14.0.tar.bz2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/v7ha9g7vxrw51mipxsxg47mg8lsz284y-flex-2.6.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/4x4q5v337nqhd1b6x09vnkaa0i5vr9f3-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6gyhhmffxc3n3ix3x1wn4s5fqisk7c26-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/zs98dxnvx6z89lamdim4sgs963aj0j4v-valgrind-3.14.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/zs98dxnvx6z89lamdim4sgs963aj0j4v-valgrind-3.14.0.drv' failed
```
