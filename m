From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.browser-cookie3: init at 0.6.4
Date: Mon, 06 Aug 2018 20:11:48 +0000
Message-ID: <44562.c410838120@nixpkgs.nixlore.dev>
In-Reply-To: <44562@nixpkgs.nixlore.dev>
References: <44562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44562#issuecomment-410838120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Judging from the GitHub repo, it seems like there are no tests. So please add
```nix
# No tests implemented
doCheck = false;
```
