From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.4.0 -> 0.5.0
Date: Wed, 13 Jun 2018 19:11:25 +0000
Message-ID: <41936.c397052513@nixpkgs.nixlore.dev>
In-Reply-To: <41936@nixpkgs.nixlore.dev>
References: <41936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41936#issuecomment-397052513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41936&attempt_id=80f24748-8cc7-49a9-955a-3356f39ef130)

Attempted: skim

Partial log (click to expand)
```

installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hfwg3j7y5pvrp65xv2kdizl5pp1hp00r-skim-0.5.0/bin
patching script interpreter paths in /nix/store/hfwg3j7y5pvrp65xv2kdizl5pp1hp00r-skim-0.5.0
/nix/store/hfwg3j7y5pvrp65xv2kdizl5pp1hp00r-skim-0.5.0/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/bash"
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x9q9iidkwmd486cfswsaxdymwvxcwd64-skim-0.5.0-vim
/nix/store/hfwg3j7y5pvrp65xv2kdizl5pp1hp00r-skim-0.5.0
```
