From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.3.1 -> 0.4.0
Date: Mon, 14 May 2018 07:52:08 +0000
Message-ID: <40453.c388727969@nixpkgs.nixlore.dev>
In-Reply-To: <40453@nixpkgs.nixlore.dev>
References: <40453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40453#issuecomment-388727969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40453&attempt_id=60608806-c888-497c-8fea-619a2625af54)

Attempted: pythonPackages.pytorch

Partial log (click to expand)
```
----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
CUDA not available, skipping tests
Running test_nn ...
Error: failed to parse the list of possible procesors in /sys/devices/system/cpu/possible
Error: failed to parse the list of present procesors in /sys/devices/system/cpu/present
building of '/nix/store/8jw0c9gcnx3flvmdka2vh3pravm11y28-python2.7-pytorch-0.4.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/8jw0c9gcnx3flvmdka2vh3pravm11y28-python2.7-pytorch-0.4.0.drv' failed
```
