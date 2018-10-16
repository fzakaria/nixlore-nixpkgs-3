From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlangR21: 21.0 -> 21.1.1
Date: Tue, 16 Oct 2018 06:44:10 +0000
Message-ID: <47371.c430119848@nixpkgs.nixlore.dev>
In-Reply-To: <47371@nixpkgs.nixlore.dev>
References: <47371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47371#issuecomment-430119848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47371&attempt_id=e87a75dd-7626-4c8b-824c-0c4800c4200a)

Attempted: erlangR21

Partial log (click to expand)
```
/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash: line 1: 55830 Aborted                 erlc -W +debug_info -I../include -I../../kernel/include -Werror -o../ebin digraph_utils.erl
make[3]: *** [/build/source/make/aarch64-unknown-linux-gnu/otp.mk:131: ../ebin/digraph_utils.beam] Error 134
make[3]: Leaving directory '/build/source/lib/stdlib/src'
make[2]: *** [/build/source/make/otp_subdir.mk:29: opt] Error 2
make[2]: Leaving directory '/build/source/lib/stdlib'
make[1]: *** [/build/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/build/source/lib'
make: *** [Makefile:482: libs] Error 2
builder for '/nix/store/7ljys7w20c4mlcgkw1f6dcihbnhgwgza-erlang-21.1.1.drv' failed with exit code 2
error: build of '/nix/store/7ljys7w20c4mlcgkw1f6dcihbnhgwgza-erlang-21.1.1.drv' failed
```
