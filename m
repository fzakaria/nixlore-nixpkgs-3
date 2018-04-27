From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 0.10.1 -> 0.11.2
Date: Fri, 27 Apr 2018 12:13:52 +0000
Message-ID: <39598.c384952403@nixpkgs.nixlore.dev>
In-Reply-To: <39598@nixpkgs.nixlore.dev>
References: <39598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39598#issuecomment-384952403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39598&attempt_id=71c16c9d-fdbb-4467-a0b3-a7e0f82c81a4)

Attempted: vale

Partial log (click to expand)
```
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2/share/go/src/github.com/errata-ai/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/1wggfzp66lqbnrgqd5l4p16hxl854129-vale-0.11.2...
/nix/store/sw214rcxd8dz05kghf01cxdv6mcqc727-vale-0.11.2-bin
```
