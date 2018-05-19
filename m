From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockhash: init at 0.3
Date: Sat, 19 May 2018 21:32:45 +0000
Message-ID: <40737.c390434059@nixpkgs.nixlore.dev>
In-Reply-To: <40737@nixpkgs.nixlore.dev>
References: <40737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40737#issuecomment-390434059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40737&attempt_id=35bdfb93-8ea0-46ef-bb18-130bf83437bf)

Attempted: blockhash

Partial log (click to expand)
```
installing
Waf: Entering directory `/private/tmp/nix-build-blockhash-0.3.drv-0/source/build'
+ install /nix/store/8zd23pj65gdz23jf57xxpgxj2m6mxviq-blockhash-0.3/bin/blockhash (from build/blockhash)
Waf: Leaving directory `/private/tmp/nix-build-blockhash-0.3.drv-0/source/build'
'install' finished successfully (0.011s)
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8zd23pj65gdz23jf57xxpgxj2m6mxviq-blockhash-0.3/bin
patching script interpreter paths in /nix/store/8zd23pj65gdz23jf57xxpgxj2m6mxviq-blockhash-0.3
/nix/store/8zd23pj65gdz23jf57xxpgxj2m6mxviq-blockhash-0.3
```
