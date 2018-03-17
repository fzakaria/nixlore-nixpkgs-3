From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: 1.9.6 -> 1.10.2
Date: Sat, 17 Mar 2018 09:28:04 +0000
Message-ID: <37238.c373906769@nixpkgs.nixlore.dev>
In-Reply-To: <37238@nixpkgs.nixlore.dev>
References: <37238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37238#issuecomment-373906769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37238&attempt_id=18841bd2-c81f-4ff0-b3fe-2eb105a69eac)

Attempted: ant

Partial log (click to expand)
```
installing
unpacking source archive /nix/store/mp81xlfw0lfdbcca2rbzxdhx8ccg44c3-ant-contrib-1.0b3-bin.tar.bz2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2/lib  /nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2/bin
patching script interpreter paths in /nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2
/nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2/lib/ant/bin/antRun: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2...
/nix/store/7d3v49iw6brdcc0j8fygr5infdl4ig0s-ant-1.10.2
```
