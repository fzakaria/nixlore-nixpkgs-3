From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.plv8: 2.3.12 -> 2.3.13
Date: Wed, 28 Aug 2019 08:01:04 +0000
Message-ID: <67600.c525630403@nixpkgs.nixlore.dev>
In-Reply-To: <67600@nixpkgs.nixlore.dev>
References: <67600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67600#issuecomment-525630403
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on ```aarch64```.

```building '/nix/store/xmx42427h48y4jhvlvi9m33p6haqx06k-v8-6.4.388.40.drv'...
unpacking sources
unpacking source archive /nix/store/1g1akgzq8jwzsdbhy108vpyvv99g567w-source
source root is source
patching sources
patching script interpreter paths in tools/dev/v8gen.py
tools/dev/v8gen.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/xml30xvd7xbv98v6ciivd3yi71frh2cf-python-2.7.16/bin/python"
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
cp: cannot remove './third_party/icu/source/config.sub': Permission denied
builder for '/nix/store/xmx42427h48y4jhvlvi9m33p6haqx06k-v8-6.4.388.40.drv' failed with exit code 1
cannot build derivation '/nix/store/jk8gf1aq87ir6yb1c7bxllvhmbasd5ml-plv8-2.3.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jk8gf1aq87ir6yb1c7bxllvhmbasd5ml-plv8-2.3.13.drv' failed```
