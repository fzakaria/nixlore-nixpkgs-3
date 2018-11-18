From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.7.8 -> 3.7.9
Date: Sun, 18 Nov 2018 10:56:00 +0000
Message-ID: <50573.c439683806@nixpkgs.nixlore.dev>
In-Reply-To: <50573@nixpkgs.nixlore.dev>
References: <50573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50573#issuecomment-439683806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50573&attempt_id=6d2c10ec-a784-42b9-bcd2-809c30d748e4)

Attempted: rabbitmq-server

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source/lib/wx'
make[1]: *** [/build/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/build/source/lib'
make: *** [Makefile:464: libs] Error 2
builder for '/nix/store/07x0z4kmqv6q1zkm8vf6zf46krj1hic9-erlang-20.3.8.9.drv' failed with exit code 2
cannot build derivation '/nix/store/xrsai91c8cidfmhsf6px4bv5wh3fqm8s-rebar-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6r228f9dmc69rh0994kn3zb3kcb05xsv-elixir-1.6.6.drv': 2 dependencies couldn't be built
builder for '/nix/store/0pz0h4shg4zzlgxcsmwnsk27hg9nrp3i-erlang-20.3.8.9.drv' failed with exit code 2
cannot build derivation '/nix/store/shls4m7q9bzqxzb5x49cxnqh9f47cazn-rabbitmq-server-3.7.9.drv': 2 dependencies couldn't be built
error: build of '/nix/store/shls4m7q9bzqxzb5x49cxnqh9f47cazn-rabbitmq-server-3.7.9.drv' failed
```
