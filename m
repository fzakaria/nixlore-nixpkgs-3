From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pybullet: 2.6.1 -> 2.6.6
Date: Sun, 23 Feb 2020 20:40:51 +0000
Message-ID: <80859.r363120830@nixpkgs.nixlore.dev>
In-Reply-To: <80859@nixpkgs.nixlore.dev>
References: <80859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80859#pullrequestreview-363120830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please add `numpy` to propagatedBuildInputs

```
  ERROR: Could not find a version that satisfies the requirement numpy (from pybullet==2.6.6) (from versions: none)
  ERROR: No matching distribution found for numpy (from pybullet==2.6.6)
builder for '/nix/store/f3ay0r5hjr8s1xhx6caw690d1p649f8c-python3.8-pybullet-2.6.6.drv' failed with exit code 1; last 10 log lines:
  adding 'pybullet-2.6.6.dist-info/top_level.txt'
  adding 'pybullet-2.6.6.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pybullet-2.6.6/dist /build/pybullet-2.6.6
  Processing ./pybullet-2.6.6-cp38-cp38-linux_x86_64.whl
  ERROR: Could not find a version that satisfies the requirement numpy (from pybullet==2.6.6) (from versions: none)
  ERROR: No matching distribution found for numpy (from pybullet==2.6.6)
builder for '/nix/store/b4r7izgjg10vb96xln00jxk5zkfjcf0v-python3.7-pybullet-2.6.6.drv' failed with exit code 1; last 10 log lines:
  adding 'pybullet-2.6.6.dist-info/top_level.txt'
  adding 'pybullet-2.6.6.dist-info/RECORD'
  removing build/bdist.linux-x86_64/wheel
  Finished executing setuptoolsBuildPhase
  installing
  Executing pipInstallPhase
  /build/pybullet-2.6.6/dist /build/pybullet-2.6.6
  Processing ./pybullet-2.6.6-cp37-cp37m-linux_x86_64.whl
  ERROR: Could not find a version that satisfies the requirement numpy (from pybullet==2.6.6) (from versions: none)
  ERROR: No matching distribution found for numpy (from pybullet==2.6.6)
cannot build derivation '/nix/store/crgaqv6ahgqv33j08p3231anxg3f81f9-env.drv': 3 dependencies couldn't be built
[1 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/crgaqv6ahgqv33j08p3231anxg3f81f9-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80859
3 package failed to build:
python27Packages.pybullet python37Packages.pybullet python38Packages.pybullet
```
