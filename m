From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.6 -> 8.0.7
Date: Wed, 03 Oct 2018 19:21:44 +0000
Message-ID: <47796.c426765660@nixpkgs.nixlore.dev>
In-Reply-To: <47796@nixpkgs.nixlore.dev>
References: <47796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47796#issuecomment-426765660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47796&attempt_id=87cb6fa3-914b-4d3c-ae2b-5485a46751d0)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/share/groonga/examples/dictionary/init-db.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/sbin/groonga-httpd-restart: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7...
moving /nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/sbin/* to /nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7/bin
running install tests
Groonga 8.0.7 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/61lx5721fzqip4aykg470a2xm1wj1i3b-groonga-8.0.7' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/vym65znqglgl77xfa8m80v25j3wdcwgz-kytea-0.4.7/lib/pkgconfig:/nix/store/nfvfchzgmix8jf3p3lzc835yzzl0g0b8-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/brsnhygwzwvqnn8qf52259h2v2cwkrsy-ncurses-6.1-dev/lib/pkgconfig'>
```
