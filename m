From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 1.0.0 -> 1.1.0
Date: Wed, 14 Mar 2018 07:47:35 +0000
Message-ID: <36964.c372932377@nixpkgs.nixlore.dev>
In-Reply-To: <36964@nixpkgs.nixlore.dev>
References: <36964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36964#issuecomment-372932377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36964&attempt_id=03b30e98-41da-4d4b-a1e0-56f543a28e51)

Attempted: buildbot

Partial log (click to expand)
```
buildbot.test.unit.test_worker_ec2.TestEC2LatentWorker.test_get_image_owners
===============================================================================
[SKIPPED]
ViewBuildsEndpointMatcher is not implemented yet

buildbot.test.unit.test_www_endpointmatchers.ViewBuildsEndpointMatcherBranch.test_build
-------------------------------------------------------------------------------
Ran 5259 tests in 89.284s

PASSED (skips=237, successes=5022)
```
