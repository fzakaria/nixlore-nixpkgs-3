From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 0.4.0 -> 0.5.0
Date: Mon, 30 Jul 2018 09:20:14 +0000
Message-ID: <44219.c408801142@nixpkgs.nixlore.dev>
In-Reply-To: <44219@nixpkgs.nixlore.dev>
References: <44219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44219#issuecomment-408801142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44219&attempt_id=16e47349-a3e9-4d54-9a5d-9d66837f9d07)

Attempted: aws-sam-cli

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed aws-sam-cli-0.5.0
/build/aws-sam-cli-0.5.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0/lib  /nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0/bin
patching script interpreter paths in /nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0
checking for references to /build in /nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0...
wrapping `/nix/store/slm7zpwspd165mgspzsw6d4d1aa4q7d2-aws-sam-cli-0.5.0/bin/sam'...
```
