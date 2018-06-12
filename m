From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: init at 0.3.0
Date: Tue, 12 Jun 2018 13:04:20 +0000
Message-ID: <41877.c396581688@nixpkgs.nixlore.dev>
In-Reply-To: <41877@nixpkgs.nixlore.dev>
References: <41877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41877#issuecomment-396581688
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41877&attempt_id=9ea81418-d7de-4887-b926-b113346a7f8c)

Attempted: aws-sam-cli

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed aws-sam-cli-0.3.0
/build/aws-sam-cli-0.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0/lib  /nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0/bin
patching script interpreter paths in /nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0
checking for references to /build in /nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0...
wrapping `/nix/store/8gi36vqrci05f8jrklm0ijsc9bg216z6-aws-sam-cli-0.3.0/bin/sam'...
```
