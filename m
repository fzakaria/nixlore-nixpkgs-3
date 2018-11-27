From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.docutils: fix on darwin
Date: Tue, 27 Nov 2018 19:16:21 +0000
Message-ID: <51135.c442181878@nixpkgs.nixlore.dev>
In-Reply-To: <51135@nixpkgs.nixlore.dev>
References: <51135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51135#issuecomment-442181878
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51135&attempt_id=2769f362-ca0d-467b-84ce-c28d23da08ac)

Attempted: python37Packages.docutils

Partial log (click to expand)
```
OS: Darwin 16.3.0 Darwin Kernel Version 16.3.0: Thu Nov 17 20:23:58 PST 2016; root:xnu-3789.31.2~1/RELEASE_X86_64 (darwin, Darwin-16.3.0-x86_64-i386-64bit)
Working directory: /private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/test3
Docutils package: /private/tmp/nix-build-python3.7-docutils-0.14.drv-0/docutils-0.14/build/lib/docutils
.........................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 1337 tests in 5.239s

OK
Elapsed time: 5.872 seconds
/nix/store/6fnzfhr6w4bq2hz7p44bs9yb5xkjlzli-python3.7-docutils-0.14
```
