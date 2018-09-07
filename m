From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.5 -> 8.0.6
Date: Fri, 07 Sep 2018 05:01:08 +0000
Message-ID: <46277.c419323330@nixpkgs.nixlore.dev>
In-Reply-To: <46277@nixpkgs.nixlore.dev>
References: <46277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46277#issuecomment-419323330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46277&attempt_id=6ce9574b-beb3-45b8-975d-c79a0360d6b8)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6...
moving /nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6/sbin/* to /nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6/bin
running install tests
Groonga 8.0.6 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/szhdgk5v63w3ffakzmkc2hn26pglc1ha-kytea-0.4.7/lib/pkgconfig:/nix/store/wm3jimwrw6rp38lav4p8qz3dbahs7zzm-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/ys5m0l9hwrizy55fw0sa34l0dq3i8n6p-ncurses-6.1-dev/lib/pkgconfig'>
/nix/store/9ncd57qpv8agsc41qky3m21shgm5v9j0-groonga-8.0.6
```
