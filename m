From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.716 -> 0.8.823
Date: Sat, 31 Mar 2018 14:48:08 +0000
Message-ID: <38223.c377698106@nixpkgs.nixlore.dev>
In-Reply-To: <38223@nixpkgs.nixlore.dev>
References: <38223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38223#issuecomment-377698106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38223&attempt_id=cdc882a2-6469-4469-a19c-4c4ce23e8b7f)

Attempted: jackett

Partial log (click to expand)
```
make[4]: *** [Makefile:51: profile-do--basic--all] Error 2
make[3]: *** [Makefile:47: profiles-do--all] Error 2
make[2]: *** [Makefile:614: all-local] Error 2
make[2]: Leaving directory '/build/mono-5.0.1.1/runtime'
make[1]: *** [Makefile:532: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.0.1.1'
make: *** [Makefile:462: all] Error 2
builder for '/nix/store/ynjkawhp39rkhjqs25h943snkvx6y4iw-mono-5.0.1.1.drv' failed with exit code 2
cannot build derivation '/nix/store/x5yf13fq9p7kmm161p44dvhwa6g5i415-jackett-0.8.823.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x5yf13fq9p7kmm161p44dvhwa6g5i415-jackett-0.8.823.drv' failed
```
