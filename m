From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: init at 0.3.0
Date: Tue, 12 Jun 2018 13:05:05 +0000
Message-ID: <41877.c396581895@nixpkgs.nixlore.dev>
In-Reply-To: <41877@nixpkgs.nixlore.dev>
References: <41877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41877#issuecomment-396581895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41877&attempt_id=da2636e0-d4c7-4642-baff-39d80fa8eade)

Attempted: aws-sam-cli

Partial log (click to expand)
```
  The script sam is installed in '/nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed aws-sam-cli-0.3.0
/private/tmp/nix-build-aws-sam-cli-0.3.0.drv-0/aws-sam-cli-0.3.0
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0/lib  /nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0/bin
patching script interpreter paths in /nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0
wrapping `/nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0/bin/sam'...
/nix/store/ng7n1fpq9big1cf12pmb0kmajzvv0l0p-aws-sam-cli-0.3.0
```
