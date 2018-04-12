From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.macpack: init at 1.0.3
Date: Thu, 12 Apr 2018 07:15:03 +0000
Message-ID: <38807.c380702817@nixpkgs.nixlore.dev>
In-Reply-To: <38807@nixpkgs.nixlore.dev>
References: <38807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38807#issuecomment-380702817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Seems like there are no tests, so please redisable them after all:
```
# no tests implemented
doCheck = false;
```
