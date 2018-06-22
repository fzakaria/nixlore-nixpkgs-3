From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 11:59:19 +0000
Message-ID: <41894.c399418608@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399418608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=e601a1ed-5afe-402c-8540-a2ed27dbb4be)

Attempted: aws-sam-cli, jrnl, pirate-get, python

Partial log (click to expand)
```
/private/tmp/nix-build-aws-sam-cli-0.4.0.drv-0/aws-sam-cli-0.4.0
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/lib  /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/bin
patching script interpreter paths in /nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0
wrapping `/nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0/bin/sam'...
/nix/store/ap30wphgb2grrd0rjf4gca5dl1aqr0nc-aws-sam-cli-0.4.0
/nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8
/nix/store/h246hwcg1cn7842mcrx5alx91y7fvr7p-pirate-get-0.3.1
/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15
```
