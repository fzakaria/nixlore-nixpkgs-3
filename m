From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: 0.4.1099 -> 0.4.1128
Date: Thu, 16 Aug 2018 18:09:52 +0000
Message-ID: <45127.c413635737@nixpkgs.nixlore.dev>
In-Reply-To: <45127@nixpkgs.nixlore.dev>
References: <45127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45127#issuecomment-413635737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45127&attempt_id=27238476-c105-47e2-938f-a79228ff4073)

Attempted: you-get

Partial log (click to expand)
```
  The script you-get is installed in '/nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed you-get-0.4.1128
/private/tmp/nix-build-you-get-0.4.1128.drv-0/you-get-0.4.1128
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128/lib  /nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128/bin
patching script interpreter paths in /nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128
wrapping `/nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128/bin/you-get'...
/nix/store/ax636myya7smvvrh5ab3zxpysxpscx2c-you-get-0.4.1128
```
