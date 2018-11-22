From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 12:57:33 +0000
Message-ID: <50835.c441022960@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441022960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=90df15a8-9408-49fe-b3ad-365e50c94c43)

Attempted: go_1_11

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/zik8xm2bklh35yvry2shk29ryv6fg1s2-go-1.11.2/share/go/test/bench/go1  3.661s

##### ../test

ALL TESTS PASSED
/nix/store/zik8xm2bklh35yvry2shk29ryv6fg1s2-go-1.11.2
```
