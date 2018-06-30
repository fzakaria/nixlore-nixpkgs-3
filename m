From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antibody: 3.5.0 -> 3.5.1
Date: Sat, 30 Jun 2018 17:05:06 +0000
Message-ID: <42818.c401553677@nixpkgs.nixlore.dev>
In-Reply-To: <42818@nixpkgs.nixlore.dev>
References: <42818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42818#issuecomment-401553677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42818&attempt_id=11514f40-9fb8-4eb8-afaa-56d158a10f24)

Attempted: antibody

Partial log (click to expand)
```
/private/tmp/nix-build-antibody-3.5.1.drv-0/go /private/tmp/nix-build-antibody-3.5.1.drv-0
/private/tmp/nix-build-antibody-3.5.1.drv-0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6cyp054ks4mbp5yvdd8j1zkhz33kbjs-antibody-3.5.1-bin/bin
patching script interpreter paths in /nix/store/v6cyp054ks4mbp5yvdd8j1zkhz33kbjs-antibody-3.5.1-bin
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/c5h99ckrc6qcdz906aafs1y8l8i5wgcb-antibody-3.5.1
/nix/store/c5h99ckrc6qcdz906aafs1y8l8i5wgcb-antibody-3.5.1/share/go/src/github.com/getantibody/antibody/scripts/profiling/work.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/v6cyp054ks4mbp5yvdd8j1zkhz33kbjs-antibody-3.5.1-bin
```
