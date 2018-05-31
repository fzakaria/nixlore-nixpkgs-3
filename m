From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: Allow newer graphviz
Date: Thu, 31 May 2018 10:45:41 +0000
Message-ID: <41308.c393491480@nixpkgs.nixlore.dev>
In-Reply-To: <41308@nixpkgs.nixlore.dev>
References: <41308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41308#issuecomment-393491480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41308&attempt_id=74822920-9ebc-479f-af90-996c36303743)

Attempted: darcs, hydra

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21
shrinking /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21/bin/hydra-evaluator
shrinking /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21/bin/hydra-eval-jobs
shrinking /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21/bin/hydra-queue-runner
patching script interpreter paths in /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21
checking for references to /build in /nix/store/dcy8pkmqkhkacqa6304s6wphzxnbr924-hydra-2017-11-21...
finalPhase
build time elapsed:  0m0.521s 0m0.507s 1m17.851s 0m8.203s
```
