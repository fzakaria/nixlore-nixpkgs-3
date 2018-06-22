From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 11:52:26 +0000
Message-ID: <41894.c399416939@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399416939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=d3b52710-51cd-407b-9470-4db53911330a)

Attempted: aws-sam-cli, jrnl, pirate-get, python

The following builds were skipped because they don't evaluate on x86_64-darwin: conan

Partial log (click to expand)
```
Installing collected packages: aws-sam-cli
  The script sam is installed in '/nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed aws-sam-cli-0.4.0
/private/tmp/nix-build-aws-sam-cli-0.4.0.drv-0/aws-sam-cli-0.4.0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/lib  /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/bin
patching script interpreter paths in /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0
wrapping `/nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/bin/sam'...
```
