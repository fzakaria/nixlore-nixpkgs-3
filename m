From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Wed, 08 Aug 2018 10:01:32 +0000
Message-ID: <44700.c411354056@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-411354056
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=b5f5fee5-715d-4449-a500-7e11ccc3cfb1)

Attempted: skim

Partial log (click to expand)
```

installing
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ksq9r34j1535y4r1ja2w68azak9xsfi-skim-0.5.1/bin
patching script interpreter paths in /nix/store/6ksq9r34j1535y4r1ja2w68azak9xsfi-skim-0.5.1
/nix/store/6ksq9r34j1535y4r1ja2w68azak9xsfi-skim-0.5.1/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/v16x04nd6fdmfhqqyjs88ij1yv0gcg5f-skim-0.5.1-vim
/nix/store/6ksq9r34j1535y4r1ja2w68azak9xsfi-skim-0.5.1
```
