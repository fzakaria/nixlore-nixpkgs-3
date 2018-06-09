From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-bt: fix darwin build
Date: Sat, 09 Jun 2018 23:20:49 +0000
Message-ID: <41770.c396005712@nixpkgs.nixlore.dev>
In-Reply-To: <41770@nixpkgs.nixlore.dev>
References: <41770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41770#issuecomment-396005712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41770&attempt_id=c2e2b3fe-b660-4977-ae47-31a2008496df)

Attempted: synapse-bt

Partial log (click to expand)
```
test it_works ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

installing
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2hn0z9nnsa85j4ac2xhask0v5fvnz5h-synapse-bt-unstable-2018-06-04/bin
patching script interpreter paths in /nix/store/p2hn0z9nnsa85j4ac2xhask0v5fvnz5h-synapse-bt-unstable-2018-06-04
/nix/store/p2hn0z9nnsa85j4ac2xhask0v5fvnz5h-synapse-bt-unstable-2018-06-04
```
