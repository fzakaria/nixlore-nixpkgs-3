From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sklearn-deap: init at 0.2.2
Date: Sat, 23 Jun 2018 16:06:15 +0000
Message-ID: <42372.c399689307@nixpkgs.nixlore.dev>
In-Reply-To: <42372@nixpkgs.nixlore.dev>
References: <42372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42372#issuecomment-399689307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42372&attempt_id=5c576bd3-d1e6-48af-9bcf-40e1e5376d07)

Attempted: python3Packages.sklearn-deap

Partial log (click to expand)
```
>>  raise self.failureException('0 != 1')


----------------------------------------------------------------------
Ran 8229 tests in 195.782s

FAILED (SKIP=62, failures=1)
builder for '/nix/store/hy0sf63hp694pk95svxj6x1gap3pzcmr-python3.6-scikit-learn-0.19.1.drv' failed with exit code 1
cannot build derivation '/nix/store/zsn8516bkpc86pma6xn1zhn4wvpwzy3r-python3.6-sklearn-deap-0.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zsn8516bkpc86pma6xn1zhn4wvpwzy3r-python3.6-sklearn-deap-0.2.2.drv' failed
```
