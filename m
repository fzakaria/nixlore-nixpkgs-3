From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Groonga: 7.1.0 -> 8.0.0
Date: Fri, 23 Feb 2018 07:49:20 +0000
Message-ID: <35382.c367935096@nixpkgs.nixlore.dev>
In-Reply-To: <35382@nixpkgs.nixlore.dev>
References: <35382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35382#issuecomment-367935096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35382&attempt_id=8be47096-b898-4470-ad96-72d2ab6ec707)

Partial log (click to expand)
```
/nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0/share/groonga/examples/dictionary/gene95/gene-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0/share/groonga/examples/dictionary/eijiro/eijiro-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0/share/groonga/examples/dictionary/edict/edict-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0...
moving /nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0/sbin/* to /nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0/bin
running install tests
Groonga 8.0.0 [linux-gnu,aarch64,utf8,match-escalation-threshold=0,nfkc,mecab,onigmo,epoll]

configure options: < '--disable-static' '--disable-dependency-tracking' '--prefix=/nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0' 'CC=gcc' 'CXX=g++' 'PKG_CONFIG_PATH=/nix/store/izzww96jknhzp2j01m976yynh6rxwgz4-kytea-0.4.7/lib/pkgconfig:/nix/store/28kwa02i8805agq28x1bs87k7mcw7ph4-libedit-20160903-3.1-dev/lib/pkgconfig:/nix/store/jh7aq2ri0wcsyphzxpfr481a3bf3l9s7-ncurses-6.0-20171125-dev/lib/pkgconfig'>
/nix/store/pyv7vdpmnn9s347bxfl08zs4n7fvk7k7-groonga-8.0.0
```
