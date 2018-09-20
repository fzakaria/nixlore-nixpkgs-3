From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: 0.4.1128 -> 0.4.1148
Date: Thu, 20 Sep 2018 05:21:15 +0000
Message-ID: <46928.c423043572@nixpkgs.nixlore.dev>
In-Reply-To: <46928@nixpkgs.nixlore.dev>
References: <46928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46928#issuecomment-423043572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46928&attempt_id=b080270a-4672-41d5-b990-7d30ed54d035)

Attempted: you-get

Partial log (click to expand)
```
  The script you-get is installed in '/nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed you-get-0.4.1148
/private/tmp/nix-build-you-get-0.4.1148.drv-0/you-get-0.4.1148
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148/lib  /nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148/bin
patching script interpreter paths in /nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148
wrapping `/nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148/bin/you-get'...
/nix/store/cil1dw82729jh48j4hxmlbn3ark33k0v-you-get-0.4.1148
```
