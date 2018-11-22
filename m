From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 12:10:30 +0000
Message-ID: <50835.c441011227@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441011227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=edd522af-1d57-4cae-9e8a-fd3b135aaab4)

Attempted: go_1_11

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/qqrfqixj7xcx0q65fd9knn3lrzlczhk4-go-1.11.2/share/go/test/bench/go1  4.437s

##### ../test

ALL TESTS PASSED
/nix/store/qqrfqixj7xcx0q65fd9knn3lrzlczhk4-go-1.11.2
```
