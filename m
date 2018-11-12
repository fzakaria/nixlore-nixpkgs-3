From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gremlin-console: init at 3.3.3
Date: Mon, 12 Nov 2018 17:36:14 +0000
Message-ID: <47511.c437967009@nixpkgs.nixlore.dev>
In-Reply-To: <47511@nixpkgs.nixlore.dev>
References: <47511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47511#issuecomment-437967009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47511&attempt_id=6dedb6ef-beaa-479f-a353-77e8cbd7d918)

Attempted: gremlin-console

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4/bin
patching script interpreter paths in /nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4
/nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4/opt/bin/gremlin-console: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4...
/nix/store/hxw8hbsic19bw3n67ak27sc1cl2xbavs-gremlin-console-3.3.4
```
