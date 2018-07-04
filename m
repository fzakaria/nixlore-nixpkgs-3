From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igv: 2.4.10 -> 2.4.11
Date: Wed, 04 Jul 2018 07:00:54 +0000
Message-ID: <43003.c402383124@nixpkgs.nixlore.dev>
In-Reply-To: <43003@nixpkgs.nixlore.dev>
References: <43003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43003#issuecomment-402383124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43003&attempt_id=e7d9e7a0-d5e9-431d-a2e8-744734763de7)

Attempted: igv

Partial log (click to expand)
```
'igv.command' -> '/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/share/igv.command'
'igv.jar' -> '/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/share/igv.jar'
'igv.sh' -> '/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/share/igv.sh'
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/bin
patching script interpreter paths in /nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11
/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/share/igv.command: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11/share/igv.sh: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/dq8y684fjzpa028aviwx5ivz432zh1gb-igv-2.4.11
```
