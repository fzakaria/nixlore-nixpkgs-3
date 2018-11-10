From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.7 -> 8.0.8
Date: Sat, 10 Nov 2018 02:46:54 +0000
Message-ID: <50107.c437552466@nixpkgs.nixlore.dev>
In-Reply-To: <50107@nixpkgs.nixlore.dev>
References: <50107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50107#issuecomment-437552466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50107&attempt_id=2ed3a295-396e-4442-a5d7-41c6e819c3d2)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8...
moving /nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/sbin/* to /nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8/bin
running install tests
Groonga 8.0.8 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/lli17ccgsv1iyf5zlmddp8kjnny63g80-groonga-8.0.8' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/2cgnayb1ak10wlpjfiwv9703ibp20akq-kytea-0.4.7/lib/pkgconfig:/nix/store/i8klk6l8vj98kgd58wib87fbm7x3qlkb-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/bmnm5x5c7sp6yyi0v3d6i4ysnd93sym0-ncurses-6.1-dev/lib/pkgconfig'>
```
