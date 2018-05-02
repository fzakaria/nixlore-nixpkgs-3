From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.9.1
Date: Wed, 02 May 2018 18:59:40 +0000
Message-ID: <39876.c386084932@nixpkgs.nixlore.dev>
In-Reply-To: <39876@nixpkgs.nixlore.dev>
References: <39876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39876#issuecomment-386084932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39876&attempt_id=43d0568f-31ab-435a-a2c3-a57e07c0a744)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/plan9/mksysnum_plan9.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/1g928zh5q9vhk11qchv5cz213r4pxzjc-mattermost-4.9.1/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/dr80a9mwy52yqaxc9n9lw35mqm4yc08p-stdenv-darwin/setup: line 106: patchelf: command not found
builder for '/nix/store/6ljpsk7mbpg5if41gvqqvng3xsrbzwkn-mattermost-4.9.1.drv' failed with exit code 127
error: build of '/nix/store/6ljpsk7mbpg5if41gvqqvng3xsrbzwkn-mattermost-4.9.1.drv' failed
```
