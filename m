From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.3.1 -> 0.4.0
Date: Mon, 14 May 2018 06:49:54 +0000
Message-ID: <40453.c388713915@nixpkgs.nixlore.dev>
In-Reply-To: <40453@nixpkgs.nixlore.dev>
References: <40453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40453#issuecomment-388713915
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40453&attempt_id=ae7a3282-27e7-443d-bcad-060df32a642a)

Attempted: pythonPackages.pytorch

Partial log (click to expand)
```
common.py:446: RuntimeWarning: could not download test file 'https://download.pytorch.org/test_data/legacy_modules.t7'
  warnings.warn(msg, RuntimeWarning)
.sError: failed to parse the list of possible procesors in /sys/devices/system/cpu/possible
Error: failed to parse the list of present procesors in /sys/devices/system/cpu/present
.......ss.......
----------------------------------------------------------------------
Ran 18 tests in 2.653s

OK (skipped=3)
/nix/store/8lhrqgqlg8p9a0y3z1jc767r7azikhcw-python2.7-pytorch-0.4.0
```
