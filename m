From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Yosys updates
Date: Wed, 17 Oct 2018 06:51:58 +0000
Message-ID: <48605.c430510751@nixpkgs.nixlore.dev>
In-Reply-To: <48605@nixpkgs.nixlore.dev>
References: <48605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48605#issuecomment-430510751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48605&attempt_id=b3f6d801-029b-4841-8807-61c1a108c919)

Attempted: symbiyosys

The following builds were skipped because they don't evaluate on x86_64-darwin: nextpnr

Partial log (click to expand)
```
no configure script, doing nothing
building
installing
patching script interpreter paths in /nix/store/9h2hsa34pdrqyqdg5ngs987ds8b71vwv-symbiyosys-2018.09.12/bin/sby
/nix/store/9h2hsa34pdrqyqdg5ngs987ds8b71vwv-symbiyosys-2018.09.12/bin/sby: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/8rw1vq2k50g7jgniskzs51qjb47w8nhz-python3-3.6.6/bin/python3"
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9h2hsa34pdrqyqdg5ngs987ds8b71vwv-symbiyosys-2018.09.12/bin
patching script interpreter paths in /nix/store/9h2hsa34pdrqyqdg5ngs987ds8b71vwv-symbiyosys-2018.09.12
/nix/store/9h2hsa34pdrqyqdg5ngs987ds8b71vwv-symbiyosys-2018.09.12
```
