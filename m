From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Thu, 27 Sep 2018 08:59:02 +0000
Message-ID: <47371.c425014401@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-425014401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=1efe25e5-4314-4a16-b181-8a72bff3b290)

Attempted: erlangR21

Partial log (click to expand)
```
init terminating in do_boot ({undef,[{asn1ct_func,start_link,[],[]},{prepare_templates,gen_asn1ct_eval,1,[{_},{_}]},{init,start_em,1,[]},{init,do_boot,3,[]}]})

Crash dump is being written to: erl_crash.dump...done
make[2]: *** [Makefile:138: asn1ct_eval_ext.erl] Error 1
make[2]: Leaving directory '/build/source/lib/asn1/src'
make[1]: *** [/build/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/build/source/lib'
make: *** [Makefile:575: secondary_bootstrap_build] Error 2
builder for '/nix/store/6jbs52qb2cb9m72kw92flnnx0n8gj65l-erlang-21.1.drv' failed with exit code 2
error: build of '/nix/store/6jbs52qb2cb9m72kw92flnnx0n8gj65l-erlang-21.1.drv' failed
```
