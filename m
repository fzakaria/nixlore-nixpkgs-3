From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 0.10.1 -> 0.11.2
Date: Fri, 27 Apr 2018 12:14:54 +0000
Message-ID: <39598.c384952597@nixpkgs.nixlore.dev>
In-Reply-To: <39598@nixpkgs.nixlore.dev>
References: <39598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39598#issuecomment-384952597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39598&attempt_id=d338f522-df5d-4870-b612-c325c19c4d27)

Attempted: vale

Partial log (click to expand)
```
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/scripts/sign.sh: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/gobwas/glob/bench.sh: interpreter directive changed from " /bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2/share/go/src/github.com/errata-ai/vale/vendor/github.com/jdkato/regexp/export.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/nx61l7zl8gzhmfdq0jiq04w3mw1x22qk-vale-0.11.2...
/nix/store/m1il4jzkb42y1ir7qwvsx600jzc8ff5f-vale-0.11.2-bin
```
