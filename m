From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 8.0.2 -> 8.0.5
Date: Thu, 09 Aug 2018 00:38:54 +0000
Message-ID: <44783.c411599431@nixpkgs.nixlore.dev>
In-Reply-To: <44783@nixpkgs.nixlore.dev>
References: <44783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44783#issuecomment-411599431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44783&attempt_id=90fdd64f-1acf-46e8-945e-a1a7f44a8f32)

Attempted: groonga

Partial log (click to expand)
```
/nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/sbin/groonga-httpd-restart: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5...
moving /nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/sbin/* to /nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5/bin
running install tests
Groonga 8.0.5 [linux-gnu,x86_64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/m4dbxdbggxsa90m9w6zqyp1kph1qfy0b-groonga-8.0.5' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/n3x8v9yc3sczi4wf23x03g0vbgmi9pak-kytea-0.4.7/lib/pkgconfig:/nix/store/g5bpi4farlcdlyxy741785k3pym0sh56-libedit-20180525-3.1-dev/lib/pkgconfig:/nix/store/i1lyv0v01z1ivndra433kvmaagfhlmym-ncurses-6.1-dev/lib/pkgconfig'>
```
