From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wcc: init unstable at 2018-04-05
Date: Wed, 04 Jul 2018 11:34:49 +0000
Message-ID: <43014.c402452450@nixpkgs.nixlore.dev>
In-Reply-To: <43014@nixpkgs.nixlore.dev>
References: <43014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43014#issuecomment-402452450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43014&attempt_id=a1c1b389-9595-469b-979c-2c4c2df8e75d)

Attempted: wcc

Partial log (click to expand)
```
shrinking /nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wld
gzipping man pages under /nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin
patching script interpreter paths in /nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05
/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/share/wcc/scripts/md5.wsh: interpreter directive changed from "/home/jonathan/solution-exp/unlinking/awareness/self/wcc/src/wsh/wsh" to "/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wsh"
/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/share/wcc/scripts/read.wsh: interpreter directive changed from "/home/jonathan/solution-exp/unlinking/awareness/self/wcc/src/wsh/wsh" to "/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wsh"
/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wcch: interpreter directive changed from "/usr/bin/wsh" to "/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wsh"
/nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05/bin/wldd: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/fr0ph1v2xrf6kw8j3x75yp8ifbvgid7a-wcc-unstable-2018-04-05...
```
