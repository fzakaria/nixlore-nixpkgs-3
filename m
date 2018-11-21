From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go cross compilation preparation
Date: Wed, 21 Nov 2018 18:31:26 +0000
Message-ID: <50885.c440767557@nixpkgs.nixlore.dev>
In-Reply-To: <50885@nixpkgs.nixlore.dev>
References: <50885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50885#issuecomment-440767557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50885&attempt_id=fba97301-9aa8-4b60-b974-8a949149cfdc)

Attempted: go

Partial log (click to expand)
```

##### ../test/bench/go1
testing: warning: no tests to run
PASS
ok      _/nix/store/sa7wl4n844rws28wzzx9wm56spdi3qfn-go-1.11.2/share/go/test/bench/go1  3.425s

##### ../test

ALL TESTS PASSED
/nix/store/sa7wl4n844rws28wzzx9wm56spdi3qfn-go-1.11.2
```
