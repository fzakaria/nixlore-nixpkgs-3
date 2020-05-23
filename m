From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Sat, 23 May 2020 11:13:06 +0000
Message-ID: <71263.r417270776@nixpkgs.nixlore.dev>
In-Reply-To: <71263@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#pullrequestreview-417270776
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review failed with:

```
builder for '/nix/store/r72jnp137hfglvgvj1ab2kk3vzkha3wg-python3.8-confuse-1.0.0.drv' failed with exit code 1; last 10 log lines:
  - ['\\build\\source\\~\\AppData\\Roaming']
  + ['C:\\Users\\test\\AppData\\Roaming']
  
  Name         Stmts   Miss  Cover
  --------------------------------
  confuse.py     756    122    84%
  ----------------------------------------------------------------------
  Ran 198 tests in 0.307s
  
  FAILED (SKIP=4, failures=2)
cannot build derivation '/nix/store/yhhsw9i37b6zg51mzy88cy254nfh53fl-env.drv': 1 dependencies couldn't be built
[7 built (1 failed), 30 copied (7.7 MiB), 1.7 MiB DL]
error: build of '/nix/store/yhhsw9i37b6zg51mzy88cy254nfh53fl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71263
1 package failed to build:
python38Packages.confuse

5 packages built:
python27Packages.confuse python27Packages.nose-show-skipped python37Packages.confuse python37Packages.nose-show-skipped python38Packages.nose-show-skipped
```

Please disable the build for python 3.8.
