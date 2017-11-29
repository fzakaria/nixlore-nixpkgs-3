From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Wed, 29 Nov 2017 21:16:05 +0000
Message-ID: <32175.r79999617@nixpkgs.nixlore.dev>
In-Reply-To: <32175@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#pullrequestreview-79999617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:459: apt-dater] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-apt-dater-1.0.3.drv-0/apt-dater-1.0.3/src'
make[1]: *** [Makefile:419: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-apt-dater-1.0.3.drv-0/apt-dater-1.0.3'
make: *** [Makefile:358: all] Error 2
builder for '/nix/store/w5l7lw72pzlajpbmlb4y90zii898yvp2-apt-dater-1.0.3.drv' failed with exit code 2
error: build of '/nix/store/w5l7lw72pzlajpbmlb4y90zii898yvp2-apt-dater-1.0.3.drv' on 'ssh://mac1' failed: builder for '/nix/store/w5l7lw72pzlajpbmlb4y90zii898yvp2-apt-dater-1.0.3.drv' failed with exit code 2
builder for '/nix/store/w5l7lw72pzlajpbmlb4y90zii898yvp2-apt-dater-1.0.3.drv' failed with exit code 1
error: build of '/nix/store/w5l7lw72pzlajpbmlb4y90zii898yvp2-apt-dater-1.0.3.drv' failed
```
