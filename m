From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.3 -> 11.7.4
Date: Tue, 05 Jun 2018 22:52:20 +0000
Message-ID: <41510.c394885521@nixpkgs.nixlore.dev>
In-Reply-To: <41510@nixpkgs.nixlore.dev>
References: <41510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41510#issuecomment-394885521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41510&attempt_id=52a04217-56e9-4a6a-9ba8-166014468fe3)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/bin/mpstat
shrinking /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/bin/pidstat
shrinking /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/bin/cifsiostat
gzipping man pages under /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/lib  /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/bin
patching script interpreter paths in /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4
/nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gz1jvhynz6ixwh9z33kw5fi603nq090q-sysstat-11.7.4...
```
