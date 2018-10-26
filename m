From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Fri, 26 Oct 2018 15:00:43 +0000
Message-ID: <49158.c433438047@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433438047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=dbfc4b47-e689-4254-84cf-95f4280c9d18)

Attempted: doh-proxy

Partial log (click to expand)
```

----------------------------------------------------------------------
Ran 20 tests in 7.009s

FAILED (failures=1)
Test failed: <unittest.runner.TextTestResult run=20 errors=0 failures=1>
error: Test failed: <unittest.runner.TextTestResult run=20 errors=0 failures=1>
builder for '/nix/store/26aibaqv40sy7y79c9pi2f9861fdkgnl-python3.6-aioh2-0.2.2.drv' failed with exit code 1
cannot build derivation '/nix/store/wwyzlcyvlaif7smfm7hdj4cyscjp1vg7-python3.6-doh-proxy-0.0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wwyzlcyvlaif7smfm7hdj4cyscjp1vg7-python3.6-doh-proxy-0.0.8.drv' failed
```
