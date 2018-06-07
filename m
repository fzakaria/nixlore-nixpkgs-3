From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: use curl with blocking resolver
Date: Thu, 07 Jun 2018 08:59:54 +0000
Message-ID: <41619.c395346795@nixpkgs.nixlore.dev>
In-Reply-To: <41619@nixpkgs.nixlore.dev>
References: <41619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41619#issuecomment-395346795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41619&attempt_id=3517cff4-a94f-41e6-8f31-0683b3b6d3ed)

Attempted: curl, nix

Partial log (click to expand)
```
running test tests/fetchMercurial.sh... [SKIP]
running test tests/signing.sh... [PASS]
running test tests/run.sh... [PASS]
running test tests/brotli.sh... [PASS]
running test tests/pure-eval.sh... [PASS]
running test tests/check.sh... [PASS]
running test tests/plugins.sh... [PASS]
All tests succeeded
/nix/store/bzspsgimak6r72wg615vky75jsfpfrvk-curl-7.60.0-bin
/nix/store/zqpncg11frcv05v0nzhaxlvxdsckx0pj-nix-2.0.4
```
