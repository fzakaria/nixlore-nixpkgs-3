From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: 2.2.4 -> 2.2.5
Date: Wed, 18 Apr 2018 19:59:37 +0000
Message-ID: <39119.c382510445@nixpkgs.nixlore.dev>
In-Reply-To: <39119@nixpkgs.nixlore.dev>
References: <39119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39119#issuecomment-382510445
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39119&attempt_id=0059d5a8-106b-405f-a1db-41b80041bd4f)

Attempted: sherpa

Partial log (click to expand)
```
make[4]: Leaving directory '/build/SHERPA-MC-2.2.5/AMEGIC++/Amplitude'
make[3]: *** [Makefile:699: all-recursive] Error 1
make[3]: Leaving directory '/build/SHERPA-MC-2.2.5/AMEGIC++/Amplitude'
make[2]: *** [Makefile:491: all-recursive] Error 1
make[2]: Leaving directory '/build/SHERPA-MC-2.2.5/AMEGIC++'
make[1]: *** [Makefile:570: all-recursive] Error 1
make[1]: Leaving directory '/build/SHERPA-MC-2.2.5'
make: *** [Makefile:496: all] Error 2
builder for '/nix/store/aizqbwd888377jzzrl0qxqaz9k8mfmgg-sherpa-2.2.5.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/aizqbwd888377jzzrl0qxqaz9k8mfmgg-sherpa-2.2.5.drv' failed
```
