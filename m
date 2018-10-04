From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot-worker: 1.3.0 -> 1.4.0
Date: Thu, 04 Oct 2018 06:36:17 +0000
Message-ID: <47853.c426901672@nixpkgs.nixlore.dev>
In-Reply-To: <47853@nixpkgs.nixlore.dev>
References: <47853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47853#issuecomment-426901672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47853&attempt_id=92c61559-fdac-409e-a1cc-8204dc03469a)

Attempted: buildbot-worker

Partial log (click to expand)
```
===============================================================================
[SKIPPED]
not a win32 platform

buildbot_worker.test.unit.test_runprocess.TestRunProcess.testPipeString
-------------------------------------------------------------------------------
Ran 238 tests in 8.113s

PASSED (skips=1, successes=237)
/nix/store/v1bkigxsdfcm7jd38m1mi4kgg908xx07-buildbot-worker-1.4.0
```
