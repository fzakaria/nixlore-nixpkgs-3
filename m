From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.0 -> 8.0.1
Date: Wed, 11 Apr 2018 06:54:11 +0000
Message-ID: <38729.c380346930@nixpkgs.nixlore.dev>
In-Reply-To: <38729@nixpkgs.nixlore.dev>
References: <38729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38729#issuecomment-380346930
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38729&attempt_id=57193a36-39b1-429c-a78e-48a1a0bf55cc)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/sbin/groonga-httpd-restart: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-groonga-8.0.1.drv-0 in /nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1...
moving /nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/sbin/* to /nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1/bin
running install tests
Groonga 8.0.1 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/q7ml0yi4cgbk80hzsps8ili5c6iypp4r-groonga-8.0.1' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/z60vkn1va22ykk6pcv1230vqvwykmm96-kytea-0.4.7/lib/pkgconfig:/nix/store/2b79aq4rdxvpxh8ax36l4bhlaw9ql4m6-libedit-20160903-3.1-dev/lib/pkgconfig:/nix/store/vbrd04c1d93vbmigf7zvjf5cjkl63xds-ncurses-6.1-dev/lib/pkgconfig'>
```
