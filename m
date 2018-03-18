From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml56: 5.6 -> 5.7.1
Date: Sun, 18 Mar 2018 15:13:52 +0000
Message-ID: <37320.c374007013@nixpkgs.nixlore.dev>
In-Reply-To: <37320@nixpkgs.nixlore.dev>
References: <37320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37320#issuecomment-374007013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37320&attempt_id=153ca9dd-2b64-45bc-a8e6-e2da61d12e86)

Attempted: polyml56

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1
shrinking /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/bin/poly
shrinking /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/bin/polyimport
gzipping man pages under /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/lib  /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/bin
patching script interpreter paths in /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1
/nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1/bin/polyc: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1...
/nix/store/hdnl0k82jis5sdd316mj2c8cyq7a8dix-polyml-5.7.1
```
