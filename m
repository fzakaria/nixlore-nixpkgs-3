From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Groonga: 7.1.0 -> 8.0.0
Date: Fri, 23 Feb 2018 07:37:33 +0000
Message-ID: <35382.c367933142@nixpkgs.nixlore.dev>
In-Reply-To: <35382@nixpkgs.nixlore.dev>
References: <35382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35382#issuecomment-367933142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35382&attempt_id=5d26fe87-0105-4b3d-b903-cb50d1a6a696)

Partial log (click to expand)
```
/nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
/nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-groonga-8.0.0.drv-0 in /nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0...
moving /nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/sbin/* to /nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0/bin
running install tests
Groonga 8.0.0 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/j90cg4lpvdpl600xyvj1h9kkmg89iysw-groonga-8.0.0' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/1d29vscldi45d6m8gd7iwz668702ri3j-kytea-0.4.7/lib/pkgconfig:/nix/store/g569hwc9abi8dqsy8gs4hayjxq13maw3-libedit-20160903-3.1-dev/lib/pkgconfig:/nix/store/q4q75an8raicj4hrx3v2jhb6ipm2d741-ncurses-6.0-20171125-dev/lib/pkgconfig'>
```
