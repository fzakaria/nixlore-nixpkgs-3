From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: 1.0.5 -> 1.0.6
Date: Wed, 19 Sep 2018 21:51:05 +0000
Message-ID: <46903.c422970798@nixpkgs.nixlore.dev>
In-Reply-To: <46903@nixpkgs.nixlore.dev>
References: <46903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46903#issuecomment-422970798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46903&attempt_id=5b41fe81-4592-4df9-a0e8-6ce64578a7b7)

Attempted: nix

Partial log (click to expand)
```
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
running test tests/search.sh... [PASS]
running test tests/nix-copy-ssh.sh... [PASS]
All tests succeeded
/nix/store/59pyi5hl77zy5707v9l6p5gxl8w1nmm1-nix-2.1.1
```
