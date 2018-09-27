From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR20: 20.3.8 -> 20.3.8.9
Date: Thu, 27 Sep 2018 08:09:23 +0000
Message-ID: <47369.c424998726@nixpkgs.nixlore.dev>
In-Reply-To: <47369@nixpkgs.nixlore.dev>
References: <47369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47369#issuecomment-424998726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47369&attempt_id=123ad531-8a66-4c26-9a57-cb9e56248257)

Attempted: erlangR20

Partial log (click to expand)
```
init terminating in do_boot ({undef,[{asn1ct_func,start_link,[],[]},{prepare_templates,gen_asn1ct_eval,1,[{_},{_}]},{init,start_em,1,[]},{init,do_boot,3,[]}]})

Crash dump is being written to: erl_crash.dump...done
make[2]: *** [Makefile:138: asn1ct_eval_ext.erl] Error 1
make[2]: Leaving directory '/build/source/lib/asn1/src'
make[1]: *** [/build/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/build/source/lib'
make: *** [Makefile:557: secondary_bootstrap_build] Error 2
builder for '/nix/store/pdhm0ndjvmp7qbv1rnk5f1fy9s37b93b-erlang-20.3.8.9.drv' failed with exit code 2
error: build of '/nix/store/pdhm0ndjvmp7qbv1rnk5f1fy9s37b93b-erlang-20.3.8.9.drv' failed
```
