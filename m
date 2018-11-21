From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go cross compilation preparation
Date: Wed, 21 Nov 2018 18:26:12 +0000
Message-ID: <50885.c440766017@nixpkgs.nixlore.dev>
In-Reply-To: <50885@nixpkgs.nixlore.dev>
References: <50885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50885#issuecomment-440766017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50885&attempt_id=6984c3f9-edff-4e81-92fa-ca8a8e1ff44a)

Attempted: go

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/1fsa6rjj8b3s1ds7kccql1sp1d0aq2zk-go-1.11.2/share/go/test/bench/go1  5.487s

##### ../test

ALL TESTS PASSED
/nix/store/1fsa6rjj8b3s1ds7kccql1sp1d0aq2zk-go-1.11.2
```
