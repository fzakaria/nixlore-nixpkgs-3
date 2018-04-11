From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.0 -> 8.0.1
Date: Wed, 11 Apr 2018 07:11:15 +0000
Message-ID: <38729.c380350777@nixpkgs.nixlore.dev>
In-Reply-To: <38729@nixpkgs.nixlore.dev>
References: <38729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38729#issuecomment-380350777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38729&attempt_id=f0b01179-693a-4b73-b300-a856a1d278f2)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1...
moving /nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1/sbin/* to /nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1/bin
running install tests
Groonga 8.0.1 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/b1cf63wkb4l9yjk4yn4xxbf928b5d2pb-kytea-0.4.7/lib/pkgconfig:/nix/store/rsilfhz4ja7xf7b2awiqiwglg0dga84a-libedit-20160903-3.1-dev/lib/pkgconfig:/nix/store/d1wfh0afvscksfajf6anjgmqcva5cpwz-ncurses-6.1-dev/lib/pkgconfig'>
/nix/store/p7al3h4m0jyy40hsff8fcr880dc7c5cx-groonga-8.0.1
```
