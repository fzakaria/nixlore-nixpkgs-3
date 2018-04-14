From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c14: 2017-05-15 -> 0.3
Date: Sat, 14 Apr 2018 07:29:04 +0000
Message-ID: <38905.c381310284@nixpkgs.nixlore.dev>
In-Reply-To: <38905@nixpkgs.nixlore.dev>
References: <38905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38905#issuecomment-381310284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38905&attempt_id=1d8bd1ae-2637-448b-a06d-76053cd29b42)

Attempted: c14

Partial log (click to expand)
```
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/validate-gofmt: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/github.com/opencontainers/runc/script/validate-shfmt: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
/nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3/share/go/src/github.com/online-net/c14-cli/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/ijkmr02ikzgnd8gl1jpksyvmprx349pj-c14-cli-0.3...
/nix/store/bwn4hd5nck6zbd4r9ringm48ry9n57y7-c14-cli-0.3-bin
```
