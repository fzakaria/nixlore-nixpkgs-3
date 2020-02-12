From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python3 Packages - digi-xbee and srp
Date: Wed, 12 Feb 2020 07:32:35 +0000
Message-ID: <79688.r357235853@nixpkgs.nixlore.dev>
In-Reply-To: <79688@nixpkgs.nixlore.dev>
References: <79688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79688#pullrequestreview-357235853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to avoid:
```
arning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/c7nw0sfjgdhv66d1fa9rvny5k4h4f26r-python2.7-digi-xbee-1.3.0.drv' failed with exit code 1; last 10 log lines:
  adding 'digi_xbee-1.3.0.dist-info/top_level.txt'
  adding 'digi_xbee-1.3.0.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/digi-xbee-1.3.0/dist /build/digi-xbee-1.3.0
  DEPRECATION: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date. A future version of pip will drop support for Python 2.7. More details about Python 2 support in pip, can be found at https://pip.pypa.io/en/latest/development/release-process/#python-2-support
  Processing ./digi_xbee-1.3.0-py2-none-any.whl
  ERROR: Package 'digi-xbee' requires a different Python: 2.7.17 not in '>=3'
cannot build derivation '/nix/store/4gcrahskwpprqz9xs7p8wpsfd28xjrv2-env.drv': 1 dependencies couldn't be built
[7 built (1 failed), 3 copied (1.6 MiB), 0.3 MiB DL]
error: build of '/nix/store/4gcrahskwpprqz9xs7p8wpsfd28xjrv2-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79688
1 package failed to build:
python27Packages.digi-xbee
```
