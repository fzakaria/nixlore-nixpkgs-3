From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pirate-get: 0.3.1 -> 0.3.2
Date: Mon, 03 Sep 2018 18:19:13 +0000
Message-ID: <45975.c418172730@nixpkgs.nixlore.dev>
In-Reply-To: <45975@nixpkgs.nixlore.dev>
References: <45975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45975#issuecomment-418172730
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45975&attempt_id=6b37843c-26f0-43cb-a0a7-c8aa8a35897e)

Attempted: pirate-get

Partial log (click to expand)
```
  The script pirate-get is installed in '/nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pirate-get-0.3.2
/private/tmp/nix-build-pirate-get-0.3.2.drv-0/pirate-get-0.3.2
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2/lib  /nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2/bin
patching script interpreter paths in /nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2
wrapping `/nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2/bin/pirate-get'...
/nix/store/d5im4vrxwq6s8mn5615anf84k6k15lb2-pirate-get-0.3.2
```
