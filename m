From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: 0.4.1077 -> 0.4.1099
Date: Tue, 03 Jul 2018 21:09:37 +0000
Message-ID: <42942.c402292631@nixpkgs.nixlore.dev>
In-Reply-To: <42942@nixpkgs.nixlore.dev>
References: <42942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42942#issuecomment-402292631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42942&attempt_id=0ddafbe0-1bee-4a84-83fb-346855f2e208)

Attempted: you-get

Partial log (click to expand)
```
  The script you-get is installed in '/nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed you-get-0.4.1099
/private/tmp/nix-build-you-get-0.4.1099.drv-0/you-get-0.4.1099
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099/lib  /nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099/bin
patching script interpreter paths in /nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099
wrapping `/nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099/bin/you-get'...
/nix/store/xvm2aihf1a4ydm3a11z1wb9wfyiirhzb-you-get-0.4.1099
```
