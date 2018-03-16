From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.7.2 -> 4.8.0
Date: Fri, 16 Mar 2018 22:29:56 +0000
Message-ID: <37200.c373862176@nixpkgs.nixlore.dev>
In-Reply-To: <37200@nixpkgs.nixlore.dev>
References: <37200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37200#issuecomment-373862176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37200&attempt_id=0b2a3d43-6c06-4e3f-976d-5351115ae9cb)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.govet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/stretchr/testify/.travis.gogenerate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash -e"
checking for references to /tmp/nix-build-mattermost-4.8.0.drv-0 in /nix/store/rb5z2d0rxd21w8sgrrr9p3b59frf8jnd-mattermost-4.8.0...
/nix/store/ypjvzqzz62nhv6jrkl2lq4lc6n8r6nvy-mattermost-4.8.0-bin
```
