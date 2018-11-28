From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-reparent: init at 2018-11-27
Date: Wed, 28 Nov 2018 03:27:39 +0000
Message-ID: <51157.c442306150@nixpkgs.nixlore.dev>
In-Reply-To: <51157@nixpkgs.nixlore.dev>
References: <51157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51157#issuecomment-442306150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51157&attempt_id=c1d75f1f-c3c9-49c1-aaaf-12570aa2a48f)

Attempted: gitAndTools.git-reparent

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03/bin
patching script interpreter paths in /nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03
/nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03/bin/git-reparent: interpreter directive changed from "/bin/sh" to "/nix/store/bpspdmsl0yys24gs70flsvcw3wcnl7lx-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03...
/nix/store/czk9mq685f9ssc1mcx9ds5l2k7vkvxsy-git-reparent-2017-09-03
```
