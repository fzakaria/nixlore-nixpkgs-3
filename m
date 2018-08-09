From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.2 -> 8.0.5
Date: Thu, 09 Aug 2018 00:53:32 +0000
Message-ID: <44783.c411602021@nixpkgs.nixlore.dev>
In-Reply-To: <44783@nixpkgs.nixlore.dev>
References: <44783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44783#issuecomment-411602021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44783&attempt_id=fe5c1871-99aa-4a8f-a6fa-7b5c8d86e87b)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5...
moving /nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5/sbin/* to /nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5/bin
running install tests
Groonga 8.0.5 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/cyxz212csra7fyv3w8ivwydfd20lbyaj-kytea-0.4.7/lib/pkgconfig:/nix/store/ax66081iaxh9n7pl6pcb7ikli2fq7wbi-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/y9f291dmk3al90acl7v39l8h0dcc0bv1-ncurses-6.1-dev/lib/pkgconfig'>
/nix/store/17qrrkv8v9bzyi8vyafgx5gjb90dj4cx-groonga-8.0.5
```
