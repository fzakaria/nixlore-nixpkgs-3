From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: 1.9.6 -> 1.10.2
Date: Sun, 18 Mar 2018 01:00:09 +0000
Message-ID: <37260.c373964550@nixpkgs.nixlore.dev>
In-Reply-To: <37260@nixpkgs.nixlore.dev>
References: <37260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37260#issuecomment-373964550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37260&attempt_id=cf98fcb0-4342-4d02-89f4-1e302828b721)

Attempted: ant

Partial log (click to expand)
```
installing
unpacking source archive /nix/store/mp81xlfw0lfdbcca2rbzxdhx8ccg44c3-ant-contrib-1.0b3-bin.tar.bz2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2/lib  /nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2/bin
patching script interpreter paths in /nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2
/nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2/lib/ant/bin/antRun: interpreter directive changed from " /bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2...
/nix/store/l6n421jvbmphjri6w4q9yjnx4jnhrdsr-ant-1.10.2
```
