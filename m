From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: 4.8.0 -> 4.10.0
Date: Wed, 16 May 2018 19:07:16 +0000
Message-ID: <40603.c389631659@nixpkgs.nixlore.dev>
In-Reply-To: <40603@nixpkgs.nixlore.dev>
References: <40603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40603#issuecomment-389631659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40603&attempt_id=3616bc69-d49b-41c4-9a60-ee23060d4773)

Attempted: mattermost

Partial log (click to expand)
```
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/fuzz.sh: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/pelletier/go-toml/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/github.com/prometheus/procfs/ttar: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/4cyi9mg86l4733bzkiwllkivniy0s2fm-mattermost-server-4.10.0/share/go/src/github.com/mattermost/mattermost-server/vendor/gopkg.in/olivere/elastic.v5/run-es.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
building '/nix/store/vw1i8ar1k4ar3jjyprd4by81qp3jx3zz-mattermost-4.10.0.drv'...
created 6 symlinks in user environment
/nix/store/m44grvcwkvfxizcyyzfczfxm09ym5fb8-mattermost-4.10.0
```
