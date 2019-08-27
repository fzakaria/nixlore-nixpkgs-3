From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: 2019.2.*
Date: Tue, 27 Aug 2019 14:09:04 +0000
Message-ID: <67539.c525318446@nixpkgs.nixlore.dev>
In-Reply-To: <67539@nixpkgs.nixlore.dev>
References: <67539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67539#issuecomment-525318446
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package failed to build:
jetbrains.webstorm


```
builder for '/nix/store/n332j1m0m89mmwrw88n1317wpxamhi3i-webstorm-2019.2.1.drv' failed with exit code 1; last 6 log lines:
  unpacking sources
  unpacking source archive /nix/store/fx6wrmms8aalapfxxwjybk889nfr9azj-WebStorm-2019.2.1.tar.gz
  source root is WebStorm-192.6262.59
  setting SOURCE_DATE_EPOCH to timestamp 1566316279 of file WebStorm-192.6262.59/product-info.json
  patching sources
  rm: cannot remove 'jre64': No such file or directory
cannot build derivation '/nix/store/h3869vark9813cff1s0qwa7n1sigywkj-env.drv': 1 dependencies couldn't be built
```
