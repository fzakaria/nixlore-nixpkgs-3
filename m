From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kismet: 2016-07-R1 -> 2019-09-R1
Date: Mon, 18 Nov 2019 22:20:24 +0000
Message-ID: <72846.r318669671@nixpkgs.nixlore.dev>
In-Reply-To: <72846@nixpkgs.nixlore.dev>
References: <72846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72846#pullrequestreview-318669671
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

currently fails during nix-review with
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/7520z75qzn1dj3frd2q83k1f8b753zv7-kismet-2019-09-R1.drv' failed with exit code 2; last 10 log lines:
  
    https://setuptools.readthedocs.io/en/latest/easy_install.html
  
  Please make the appropriate changes for your system and try again.
  
  make[2]: *** [Makefile:14: install] Error 1
  make[2]: Leaving directory '/build/kismet-2019-09-R1/capture_sdr_rtl433'
  make[1]: *** [Makefile:336: commoninstall] Error 2
  make[1]: Leaving directory '/build/kismet-2019-09-R1'
  make: *** [Makefile:448: install] Error 2
cannot build derivation '/nix/store/bj56fqdm4g6dvghi1486pah51f08vrqd-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 8 copied (2.8 MiB), 0.9 MiB DL]
error: build of '/nix/store/bj56fqdm4g6dvghi1486pah51f08vrqd-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72846
1 package failed to build:
kismet
```
