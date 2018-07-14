From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikitlearn: apply `max_iter` patch from scikitlearn master
Date: Sat, 14 Jul 2018 11:01:55 +0000
Message-ID: <43483.c405015856@nixpkgs.nixlore.dev>
In-Reply-To: <43483@nixpkgs.nixlore.dev>
References: <43483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43483#issuecomment-405015856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43483&attempt_id=843fb0bd-080c-45d2-8c6d-e3babeef708c)

Attempted: python2.pkgs.scikitlearn, python3.pkgs.scikitlearn

Partial log (click to expand)
```
  self.class_log_prior_ = (np.log(self.class_count_) -
.........../nix/store/ryjjlrli4kxgcr8lfbs8fkhzpjiaqwrw-python3.6-scikit-learn-0.19.1/lib/python3.6/site-packages/sklearn/naive_bayes.py:461: RuntimeWarning: divide by zero encountered in log
  self.class_log_prior_ = (np.log(self.class_count_) -
.................................................................
----------------------------------------------------------------------
Ran 8230 tests in 274.656s

OK (SKIP=62)
/nix/store/a3csiki2lfcyxhwk7s84wgrds9svbgw8-python2.7-scikit-learn-0.19.1
/nix/store/ryjjlrli4kxgcr8lfbs8fkhzpjiaqwrw-python3.6-scikit-learn-0.19.1
```
