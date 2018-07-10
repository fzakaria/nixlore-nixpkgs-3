From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: add package
Date: Tue, 10 Jul 2018 15:07:33 +0000
Message-ID: <43244.c403857052@nixpkgs.nixlore.dev>
In-Reply-To: <43244@nixpkgs.nixlore.dev>
References: <43244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43244#issuecomment-403857052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43244&attempt_id=799ef6b5-3b6f-4b5e-a545-d34e426c48a4)

Attempted: drone-cli

Partial log (click to expand)
```
/private/tmp/nix-build-drone-cli-0.8.6.drv-0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4hcfzyhnsirawq9fm6rlmcvj49w2153a-drone-cli-0.8.6-bin/bin
patching script interpreter paths in /nix/store/4hcfzyhnsirawq9fm6rlmcvj49w2153a-drone-cli-0.8.6-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0sbz9vc7w2jsvfrlb48416gm0kv7k446-drone-cli-0.8.6
/nix/store/0sbz9vc7w2jsvfrlb48416gm0kv7k446-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/0sbz9vc7w2jsvfrlb48416gm0kv7k446-drone-cli-0.8.6/share/go/src/github.com/drone/drone-cli/vendor/github.com/docker/docker/hack/generate-authors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/4hcfzyhnsirawq9fm6rlmcvj49w2153a-drone-cli-0.8.6-bin
```
