From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] somatic-sniper: init 1.0.5.0
Date: Wed, 01 Aug 2018 19:31:03 +0000
Message-ID: <43403.c409694181@nixpkgs.nixlore.dev>
In-Reply-To: <43403@nixpkgs.nixlore.dev>
References: <43403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43403#issuecomment-409694181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43403&attempt_id=d5b33138-80f6-43e4-934c-13ee59eaae52)

Attempted: somatic-sniper

Partial log (click to expand)
```
[100%] Built target gtest_main
[ 70%] No install step for 'gtest160'
[ 74%] Completed 'gtest160'
[ 74%] Built target gtest160
[ 77%] No install step for 'samtools-lib'
[ 80%] Completed 'samtools-lib'
[ 80%] Built target samtools-lib
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/7iz8igvi9nkyxcgx57ks1qkf8k8fz13a-somatic-sniper-1.0.5.0.drv' failed with exit code 2
error: build of '/nix/store/7iz8igvi9nkyxcgx57ks1qkf8k8fz13a-somatic-sniper-1.0.5.0.drv' failed
```
