From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.5 -> 8.0.6
Date: Fri, 07 Sep 2018 04:46:42 +0000
Message-ID: <46277.c419321381@nixpkgs.nixlore.dev>
In-Reply-To: <46277@nixpkgs.nixlore.dev>
References: <46277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46277#issuecomment-419321381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46277&attempt_id=d032491b-6b31-405e-b2e3-e2d62276099d)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6...
moving /nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/sbin/* to /nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6/bin
running install tests
Groonga 8.0.6 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/hqz0fks2c2kplslaac46166r8rg5y4g3-groonga-8.0.6' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/l2n5wqqnkhgmm8hqnl9cxyqwcy6vh9n3-kytea-0.4.7/lib/pkgconfig:/nix/store/nz19axinbk6kb554z6yx0dmm3r14yd1v-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/n5a8v7vz4vv054vdigc5bl5qlm4ja8wy-ncurses-6.1-dev/lib/pkgconfig'>
```
