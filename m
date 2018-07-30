From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 0.4.0 -> 0.5.0
Date: Mon, 30 Jul 2018 09:19:26 +0000
Message-ID: <44219.c408800897@nixpkgs.nixlore.dev>
In-Reply-To: <44219@nixpkgs.nixlore.dev>
References: <44219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44219#issuecomment-408800897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44219&attempt_id=3fdbbeed-774b-483f-9f8b-42acca2b2442)

Attempted: aws-sam-cli

Partial log (click to expand)
```
Successfully installed aws-sam-cli-0.5.0
/build/aws-sam-cli-0.5.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0/lib  /nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0/bin
patching script interpreter paths in /nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0
checking for references to /build in /nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0...
wrapping `/nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0/bin/sam'...
/nix/store/1bbk9zq0jxg1l4bhn1jkffvjavknxh4w-aws-sam-cli-0.5.0
```
