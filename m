From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 1.4.0 -> 1.4.1
Date: Sun, 14 Oct 2018 03:01:30 +0000
Message-ID: <48369.c429592435@nixpkgs.nixlore.dev>
In-Reply-To: <48369@nixpkgs.nixlore.dev>
References: <48369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48369#issuecomment-429592435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48369&attempt_id=196f4ce9-84ed-415a-98d0-bded00904eb9)

Attempted: sigal

Partial log (click to expand)
```
  The script sigal is installed in '/nix/store/vpcc9vvaxzhgxa8lwgwx3xdcx325afhv-sigal-1.4.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed sigal-1.4.1
/private/tmp/nix-build-sigal-1.4.1.drv-0/sigal-1.4.1
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpcc9vvaxzhgxa8lwgwx3xdcx325afhv-sigal-1.4.1/lib  /nix/store/vpcc9vvaxzhgxa8lwgwx3xdcx325afhv-sigal-1.4.1/bin
patching script interpreter paths in /nix/store/vpcc9vvaxzhgxa8lwgwx3xdcx325afhv-sigal-1.4.1
wrapping `/nix/store/vpcc9vvaxzhgxa8lwgwx3xdcx325afhv-sigal-1.4.1/bin/sigal'...
pytestcachePhase
```
