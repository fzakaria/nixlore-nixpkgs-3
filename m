From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.7 -> 8.0.8
Date: Sat, 10 Nov 2018 02:55:31 +0000
Message-ID: <50107.c437552933@nixpkgs.nixlore.dev>
In-Reply-To: <50107@nixpkgs.nixlore.dev>
References: <50107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50107#issuecomment-437552933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50107&attempt_id=3b820f58-746b-4ba7-8fd7-e79e3abf7304)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8...
moving /nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/sbin/* to /nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8/bin
running install tests
Groonga 8.0.8 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/23dg2ibgmg65m2sxjdahgbsb39zi3lij-groonga-8.0.8' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/y9cf1a19y6hr7x1qbmkiy8cxfky42i1x-kytea-0.4.7/lib/pkgconfig:/nix/store/14y8bbnisbc263jnr6b9a76byjwhqqqi-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/1q4h0dk1k3sqww4487ipk29vm4v5r1nb-ncurses-6.1-dev/lib/pkgconfig'>
```
