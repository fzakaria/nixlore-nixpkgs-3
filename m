From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Wed, 24 Oct 2018 12:12:55 +0000
Message-ID: <48843.c432630383@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432630383
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48843&attempt_id=872ca564-5aa0-461c-b29f-a33b96aaae80)

Attempted: jitterentropy, rng-tools

Partial log (click to expand)
```
shrinking /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/sbin/rngd
shrinking /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/bin/rngtest
gzipping man pages under /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/bin  /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/sbin
patching script interpreter paths in /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6
checking for references to /build in /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6...
moving /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/sbin/* to /nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6/bin
/nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2
/nix/store/xj190q2ln93pw6829q1gjknbsad62920-rng-tools-6.6
```
