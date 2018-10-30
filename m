From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl-lib: fix broken startup script
Date: Tue, 30 Oct 2018 15:07:13 +0000
Message-ID: <49185.c434338621@nixpkgs.nixlore.dev>
In-Reply-To: <49185@nixpkgs.nixlore.dev>
References: <49185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49185#issuecomment-434338621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49185&attempt_id=f4dfa6d8-21e2-4ffc-9ccd-0e1ff749ebec)

Attempted: virtualglLib

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/lib  /nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin
patching script interpreter paths in /nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin/vglconnect: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin/vglrun: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin/vglserver_config: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin/vgllogin: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2/bin/vglgenkey: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2...
/nix/store/zkhlykr5y22h3qh0fv7bl8xj4pzz3nl2-virtualgl-lib-2.5.2
```
