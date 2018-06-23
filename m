From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sklearn-deap: init at 0.2.2
Date: Sat, 23 Jun 2018 16:53:48 +0000
Message-ID: <42372.c399692720@nixpkgs.nixlore.dev>
In-Reply-To: <42372@nixpkgs.nixlore.dev>
References: <42372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42372#issuecomment-399692720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42372&attempt_id=327629e5-439c-4227-a01a-d5383d40858c)

Attempted: python3Packages.sklearn-deap

Partial log (click to expand)
```
>>  raise self.failureException('0 != 1')


----------------------------------------------------------------------
Ran 8229 tests in 1791.864s

FAILED (SKIP=62, failures=2)
builder for '/nix/store/g5manl9d5m55vf5c11f3qz3sn6avbkca-python3.6-scikit-learn-0.19.1.drv' failed with exit code 1
cannot build derivation '/nix/store/g5rz9my3qw9kw5ffqwb9jj16mjclz9np-python3.6-sklearn-deap-0.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g5rz9my3qw9kw5ffqwb9jj16mjclz9np-python3.6-sklearn-deap-0.2.2.drv' failed
```
