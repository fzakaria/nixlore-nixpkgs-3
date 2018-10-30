From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Tue, 30 Oct 2018 15:10:19 +0000
Message-ID: <49185.c434339866@nixpkgs.nixlore.dev>
In-Reply-To: <49185@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#issuecomment-434339866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49185&attempt_id=2cf0b9f7-0dd9-4f7b-aecf-1c9886763cd9)

Attempted: virtualglLib

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/lib  /nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin
patching script interpreter paths in /nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin/vglserver_config: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin/vglgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin/vglrun: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin/vgllogin: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2/bin/vglconnect: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2...
/nix/store/i4jsnzwdsqk0zzbh9clv0kw01xnzjniv-virtualgl-lib-2.5.2
```
