From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 1.0.0 -> 1.1.0
Date: Wed, 14 Mar 2018 07:47:07 +0000
Message-ID: <36964.c372932276@nixpkgs.nixlore.dev>
In-Reply-To: <36964@nixpkgs.nixlore.dev>
References: <36964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36964#issuecomment-372932276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36964&attempt_id=e0a32bf2-6181-4a68-b718-53fb90dfe662)

Attempted: buildbot

Partial log (click to expand)
```
buildbot.test.unit.test_worker_ec2.TestEC2LatentWorker.test_get_image_owners
===============================================================================
[SKIPPED]
ViewBuildsEndpointMatcher is not implemented yet

buildbot.test.unit.test_www_endpointmatchers.ViewBuildsEndpointMatcherBranch.test_build
-------------------------------------------------------------------------------
Ran 5259 tests in 86.011s

PASSED (skips=238, successes=5021)
```
