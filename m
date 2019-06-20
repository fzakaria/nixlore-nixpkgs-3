From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 20 Jun 2019 03:35:01 +0000
Message-ID: <63545.c503828172@nixpkgs.nixlore.dev>
In-Reply-To: <63545@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#issuecomment-503828172
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have an eval failure
```
while evaluating the attribute 'maintainers' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/development/libraries/rocksdb/default.nix:41:5:
undefined variable 'magenbluten' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/development/libraries/rocksdb/default.nix:41:44
```

Looks like a entry was removed from the maintainers list in https://github.com/NixOS/nixpkgs/pull/63545/commits/59446b97da8a014e6a96466288fcd3209aa3ede1
