From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 11.3.1 -> 11.4.0
Date: Tue, 23 Oct 2018 10:39:09 +0000
Message-ID: <48867.c432194550@nixpkgs.nixlore.dev>
In-Reply-To: <48867@nixpkgs.nixlore.dev>
References: <48867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48867#issuecomment-432194550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48867&attempt_id=77298c09-b709-4781-b77a-a731fa56ddfd)

Attempted: gitlab-runner

Partial log (click to expand)
```
shrinking /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin/bin/pull-images-for-tests
shrinking /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin/bin/gitlab-runner
shrinking /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin/bin/gitlab-runner-helper
shrinking /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin/bin/scripts
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin/bin
patching script interpreter paths in /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin
checking for references to /build in /nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/nyvjwdnlwwnyx6m428h09wgvgmgfy530-gitlab-runner-11.4.0-bin
```
