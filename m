From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 0.10.1 -> 0.11.2
Date: Fri, 27 Apr 2018 12:14:51 +0000
Message-ID: <39598.c384952592@nixpkgs.nixlore.dev>
In-Reply-To: <39598@nixpkgs.nixlore.dev>
References: <39598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39598#issuecomment-384952592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39598&attempt_id=7785b878-a5be-44c0-a234-b6f7648eb5d3)

Attempted: vale

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/fl0mk54j1srr07fxwvx93j609mkjslgf-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/5mb2k524iv2njbk1qsj2gplwb75b5dk6-vale-0.11.2-bin
```
