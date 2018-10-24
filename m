From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.rebulk: 0.9.0 -> 1.0.0
Date: Wed, 24 Oct 2018 06:00:54 +0000
Message-ID: <48951.c432523603@nixpkgs.nixlore.dev>
In-Reply-To: <48951@nixpkgs.nixlore.dev>
References: <48951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48951#issuecomment-432523603
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48951&attempt_id=5fffcb9a-a4bd-4c94-8a73-3b2b3301153e)

Attempted: python36Packages.rebulk

Partial log (click to expand)
```
Requirement already satisfied: six in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from rebulk==1.0.0) (1.11.0)
Installing collected packages: rebulk
Successfully installed rebulk-1.0.0
/private/tmp/nix-build-python3.6-rebulk-1.0.0.drv-0/rebulk-1.0.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9byppbk4xpjyyxg3s6bbrgyyqsbi3241-python3.6-rebulk-1.0.0/lib
patching script interpreter paths in /nix/store/9byppbk4xpjyyxg3s6bbrgyyqsbi3241-python3.6-rebulk-1.0.0
pytestcachePhase
/nix/store/9byppbk4xpjyyxg3s6bbrgyyqsbi3241-python3.6-rebulk-1.0.0
```
