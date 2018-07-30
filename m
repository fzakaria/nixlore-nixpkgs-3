From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 0.4.0 -> 0.5.0
Date: Mon, 30 Jul 2018 14:32:38 +0000
Message-ID: <44219.c408884607@nixpkgs.nixlore.dev>
In-Reply-To: <44219@nixpkgs.nixlore.dev>
References: <44219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44219#issuecomment-408884607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44219&attempt_id=a236257b-1aae-4373-bc3b-da4b68f2fdda)

Attempted: aws-sam-cli

Partial log (click to expand)
```
Installing collected packages: aws-sam-cli
  The script sam is installed in '/nix/store/358y29q3hd4h88753zhpabiscxyzn39z-aws-sam-cli-0.5.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed aws-sam-cli-0.5.0
/private/tmp/nix-build-aws-sam-cli-0.5.0.drv-0/aws-sam-cli-0.5.0
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/358y29q3hd4h88753zhpabiscxyzn39z-aws-sam-cli-0.5.0/lib  /nix/store/358y29q3hd4h88753zhpabiscxyzn39z-aws-sam-cli-0.5.0/bin
patching script interpreter paths in /nix/store/358y29q3hd4h88753zhpabiscxyzn39z-aws-sam-cli-0.5.0
wrapping `/nix/store/358y29q3hd4h88753zhpabiscxyzn39z-aws-sam-cli-0.5.0/bin/sam'...
```
