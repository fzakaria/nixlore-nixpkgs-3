From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.2 -> 1.14.3
Date: Tue, 19 Jun 2018 01:50:34 +0000
Message-ID: <42195.c398248723@nixpkgs.nixlore.dev>
In-Reply-To: <42195@nixpkgs.nixlore.dev>
References: <42195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42195#issuecomment-398248723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42195&attempt_id=87cd5328-d920-479f-b749-3021eaee23e3)

Attempted: wesnoth

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3
shrinking /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3/bin/wesnoth
shrinking /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3/bin/wesnothd
gzipping man pages under /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3/bin
patching script interpreter paths in /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3
/nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3/share/wesnoth/data/tools/unit_tree/update-wmlunits: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3...
/nix/store/jxj3diij8daxbrqhjay3yfbcapcmgjpq-wesnoth-1.14.3
```
