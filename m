From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sat, 10 Jun 2017 19:05:55 +0000
Message-ID: <26381.c307584302@nixpkgs.nixlore.dev>
In-Reply-To: <26381@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#issuecomment-307584302
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another shebang issue (on darwin), not sure what's going on here.

```
../bin/diameterc -o gen -i ../ebin dict/base_rfc3588.dia
/nix/store/vkh1qq7m28v6wajva1k50a4i8x3l0r9c-bash-4.4-p12/bin/bash: ../bin/diameterc: /private/var/folders/xb/qd021gp54z3d0_rsjn6nhhn40000gn/T/nix-build-erlang-16B02.drv-0/otp-OTP_R16B02_basho8-src/bin/x86_64-ap: bad interpreter: No such file or directory
make[3]: *** [Makefile:123: gen/diameter_gen_base_rfc3588.erl] Error 126
```
