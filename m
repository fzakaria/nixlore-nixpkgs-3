From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot-worker: 1.0.0 -> 1.1.0
Date: Fri, 16 Mar 2018 12:40:57 +0000
Message-ID: <37168.c373701369@nixpkgs.nixlore.dev>
In-Reply-To: <37168@nixpkgs.nixlore.dev>
References: <37168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37168#issuecomment-373701369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37168&attempt_id=d0b0b3dc-30f0-47da-be20-4a0f40249ee0)

Attempted: buildbot-worker

Partial log (click to expand)
```
Traceback (most recent call last):
Failure: exceptions.RuntimeError: pidfile /build/buildbot-worker-1.1.0/_trial_temp/test-1.pid never appeared

buildbot_worker.test.unit.test_runprocess.TestPOSIXKilling.test_simple_interruptSignal
-------------------------------------------------------------------------------
Ran 238 tests in 152.172s

FAILED (skips=1, errors=7, successes=234)
builder for '/nix/store/nbgjiy8fjxcqxr2qi3r88kixpy6axmg8-buildbot-worker-1.1.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/nbgjiy8fjxcqxr2qi3r88kixpy6axmg8-buildbot-worker-1.1.0.drv' failed
```
