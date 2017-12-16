From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 20.1.7 -> 20.2.2
Date: Sat, 16 Dec 2017 20:53:37 +0000
Message-ID: <32722.r83983906@nixpkgs.nixlore.dev>
In-Reply-To: <32722@nixpkgs.nixlore.dev>
References: <32722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32722#pullrequestreview-83983906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:169: ../priv/x86_64-apple-darwin16.3.0/wxe_driver.so] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-erlang-20.2.1.drv-0/source/lib/wx/c_src'
make[2]: *** [/private/tmp/nix-build-erlang-20.2.1.drv-0/source/make/otp_subdir.mk:29: opt] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-erlang-20.2.1.drv-0/source/lib/wx'
make[1]: *** [/private/tmp/nix-build-erlang-20.2.1.drv-0/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-erlang-20.2.1.drv-0/source/lib'
make: *** [Makefile:464: libs] Error 2
builder for '/nix/store/63miqv9f6jxmb2h0yag56ilywv5nyd9m-erlang-20.2.1.drv' failed with exit code 2
error: build of '/nix/store/63miqv9f6jxmb2h0yag56ilywv5nyd9m-erlang-20.2.1.drv' failed
```
