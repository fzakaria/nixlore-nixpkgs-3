From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipmenu: init at 5.4.0
Date: Fri, 13 Jul 2018 20:14:52 +0000
Message-ID: <43494.c404941780@nixpkgs.nixlore.dev>
In-Reply-To: <43494@nixpkgs.nixlore.dev>
References: <43494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43494#issuecomment-404941780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43494&attempt_id=f73879cd-41a6-4d0a-96d4-f5c6bb7e2825)

Attempted: clipmenu

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0/bin
patching script interpreter paths in /nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0
/nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0/bin/.clipdel-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0/bin/.clipmenu-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0/bin/.clipmenud-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/1sh16plcflkdyksv41yv53cqsj8pn5ly-clipmenu-5.4.0
```
