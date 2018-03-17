From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: 1.9.6 -> 1.10.2
Date: Sat, 17 Mar 2018 11:00:21 +0000
Message-ID: <37238.c373911614@nixpkgs.nixlore.dev>
In-Reply-To: <37238@nixpkgs.nixlore.dev>
References: <37238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37238#issuecomment-373911614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37238&attempt_id=fa18eab1-463b-4acb-b600-09e71f574376)

Attempted: ant

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
unpacking source archive /nix/store/mp81xlfw0lfdbcca2rbzxdhx8ccg44c3-ant-contrib-1.0b3-bin.tar.bz2
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymhiik4c7604dxzlnvrrzj88d2lkcy16-ant-1.10.2/lib  /nix/store/ymhiik4c7604dxzlnvrrzj88d2lkcy16-ant-1.10.2/bin
patching script interpreter paths in /nix/store/ymhiik4c7604dxzlnvrrzj88d2lkcy16-ant-1.10.2
/nix/store/ymhiik4c7604dxzlnvrrzj88d2lkcy16-ant-1.10.2/lib/ant/bin/antRun: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/ymhiik4c7604dxzlnvrrzj88d2lkcy16-ant-1.10.2
```
