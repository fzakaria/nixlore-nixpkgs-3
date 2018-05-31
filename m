From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.14 -> 3.3.15
Date: Thu, 31 May 2018 18:40:11 +0000
Message-ID: <41324.c393634417@nixpkgs.nixlore.dev>
In-Reply-To: <41324@nixpkgs.nixlore.dev>
References: <41324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41324#issuecomment-393634417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41324&attempt_id=85320c10-52a5-4867-a65a-d0c476cb5a31)

Attempted: procps-ng

Partial log (click to expand)
```
cannot build derivation '/nix/store/4yadps8s3f6h3yck1fz6f13d91k8pq0r-xcbuild-wrapper-0.1.2-pre.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/879psd9m6k68j8gxf4gzr37bzgrijy2z-developer_cmds-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/kf83x55p8rrhfa103m5fbkxazg0jjrs1-libutil-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/shb7y7f37jpksqpjikygwmcqclii4rhx-Librpcsvc-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y28px4l16wa1n9cs3nnvic4dbhyh11wz-top-osx-10.11.6.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/v884r0figywbqpv9lq4ddij9gxlji2gq-system_cmds-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/f21w9npvmrswz39bawlgmbcv55kvs18g-top-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gv5x6r18a0mhnk5yn1g3fg1dh6sgjbb6-sysctl-1003.1-2008.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x0i0jix9lj6bflxsn5hdfwjqdybfp4lq-procps-compat-1003.1-2008.drv': 6 dependencies couldn't be built
error: build of '/nix/store/x0i0jix9lj6bflxsn5hdfwjqdybfp4lq-procps-compat-1003.1-2008.drv' failed
```
