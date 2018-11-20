From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 11:37:19 +0000
Message-ID: <50835.c440243074@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440243074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=b9871aa3-74c4-40c1-82b7-bfdfcf2bb517)

Attempted: go_1_11

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/i7n06nb48mnqxh5gr9igfxnmkz5k7viz-go-1.11/share/go/test/bench/go1    3.885s

##### ../test

ALL TESTS PASSED
/nix/store/i7n06nb48mnqxh5gr9igfxnmkz5k7viz-go-1.11
```
