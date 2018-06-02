From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: 0.4.14 -> 0.4.15
Date: Sat, 02 Jun 2018 08:42:34 +0000
Message-ID: <41376.c394070610@nixpkgs.nixlore.dev>
In-Reply-To: <41376@nixpkgs.nixlore.dev>
References: <41376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41376#issuecomment-394070610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41376&attempt_id=5dbc83f0-53f4-45e5-af91-a69a90eca7c4)

Attempted: ipfs

Partial log (click to expand)
```
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0280-plugin-git.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0300-docker-image.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0301-docker-migrate.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0400-api-security.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0410-api-add.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0500-issues-and-regressions-offline.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/t0600-issues-and-regressions-online.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness/x0601-pin-fail-test.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/30zm2sab76wxm6cmvjqj9d3mah2j1vdm-ipfs-0.4.15/share/go/src/github.com/ipfs/go-ipfs/test/sharness_test_coverage_helper.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/sq7garlw42gn0jd8a9a0fnqw4ywfxhdj-ipfs-0.4.15-bin
```
