From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 12:43:01 +0000
Message-ID: <50835.c441019338@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441019338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=41843ce4-c926-4916-a9f8-60f0ad2c91a3)

Attempted: go_1_11

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/wbzp8m44wxs5nnkla958m870qda89vjw-go-1.11.2/share/go/test/bench/go1  5.509s

##### ../test

ALL TESTS PASSED
/nix/store/wbzp8m44wxs5nnkla958m870qda89vjw-go-1.11.2
```
