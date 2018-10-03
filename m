From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.6 -> 8.0.7
Date: Wed, 03 Oct 2018 19:26:36 +0000
Message-ID: <47796.c426767109@nixpkgs.nixlore.dev>
In-Reply-To: <47796@nixpkgs.nixlore.dev>
References: <47796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47796#issuecomment-426767109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47796&attempt_id=7ad301b7-6248-4c59-98de-771fa5dd9a2c)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7...
moving /nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/sbin/* to /nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7/bin
running install tests
Groonga 8.0.7 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/bzhiylz8awd5dhw7f1i6l7z1sal02my0-groonga-8.0.7' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/yp5r32c0wm0109xpfpx9xwgxm5cjh3rj-kytea-0.4.7/lib/pkgconfig:/nix/store/cdxi8pxq3r4hrc78ympgays4931zdf6c-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/2akn8knxjkxbp40yvnnmb663f1j2ri38-ncurses-6.1-dev/lib/pkgconfig'>
```
