From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: apply other selected upstream fixes while rebuilding
Date: Tue, 18 Sep 2018 23:57:54 +0000
Message-ID: <46871.c422598395@nixpkgs.nixlore.dev>
In-Reply-To: <46871@nixpkgs.nixlore.dev>
References: <46871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46871#issuecomment-422598395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46871&attempt_id=3a2698b2-1c54-40dc-b1fe-adb08c37c17e)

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
/nix/store/qmmiwhc2yl0b74d8frg9cr6vwmvm29qm-nix-2.1.1
```
