From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.1 -> 8.0.2
Date: Wed, 02 May 2018 23:46:07 +0000
Message-ID: <39895.c386154836@nixpkgs.nixlore.dev>
In-Reply-To: <39895@nixpkgs.nixlore.dev>
References: <39895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39895#issuecomment-386154836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39895&attempt_id=31ddd31e-a654-46e5-9e3e-799e8810574e)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2...
moving /nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2/sbin/* to /nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2/bin
running install tests
Groonga 8.0.2 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/6bd0ywgj43z5kfpvf1rf6iki2a7qxzqp-kytea-0.4.7/lib/pkgconfig:/nix/store/yx2nrria4b2llb1jpdzn29bjc3j0x5jb-libedit-20170329-3.1-dev/lib/pkgconfig:/nix/store/38nr22vzckd5kxd3zsyyz2yplc32rd6s-ncurses-6.1-dev/lib/pkgconfig'>
/nix/store/w73s0vad9lrm471v6wwn7qsrjp9qr3bw-groonga-8.0.2
```
