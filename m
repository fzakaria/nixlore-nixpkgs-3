From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot-worker: 1.2.0 -> 1.3.0
Date: Thu, 09 Aug 2018 03:56:06 +0000
Message-ID: <44809.c411628897@nixpkgs.nixlore.dev>
In-Reply-To: <44809@nixpkgs.nixlore.dev>
References: <44809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44809#issuecomment-411628897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44809&attempt_id=dd1f8b02-45ac-44fe-89ee-0f1fe61f37b3)

Attempted: buildbot-worker

Partial log (click to expand)
```
===============================================================================
[SKIPPED]
not a win32 platform

buildbot_worker.test.unit.test_runprocess.TestRunProcess.testPipeString
-------------------------------------------------------------------------------
Ran 238 tests in 14.631s

PASSED (skips=1, successes=237)
/nix/store/7058dr8p9dkwnqgl5iq2lw3xhhfk9c4w-buildbot-worker-1.3.0
```
