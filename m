From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.6 -> 7.2.7
Date: Sat, 23 Jun 2018 21:12:18 +0000
Message-ID: <42461.c399710959@nixpkgs.nixlore.dev>
In-Reply-To: <42461@nixpkgs.nixlore.dev>
References: <42461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42461#issuecomment-399710959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42461&attempt_id=77b4afb0-8154-4729-bfdf-07f7b7872128)

Attempted: php

Partial log (click to expand)
```
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: retry: Resource temporarily unavailable
./configure: fork: Resource temporarily unavailable
builder for '/nix/store/1imyhism87ypfvgi84mmyk79m1znr7my-php-7.2.7.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/1imyhism87ypfvgi84mmyk79m1znr7my-php-7.2.7.drv' failed
```
