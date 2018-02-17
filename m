From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.15.post1 -> 1.0.0
Date: Sat, 17 Feb 2018 07:55:02 +0000
Message-ID: <35061.c366424763@nixpkgs.nixlore.dev>
In-Reply-To: <35061@nixpkgs.nixlore.dev>
References: <35061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35061#issuecomment-366424763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35061&attempt_id=6f7e62a5-eeb8-4730-b9f8-c40433f021da)

Partial log (click to expand)
```
[SKIPPED]
ViewBuildsEndpointMatcher is not implemented yet

buildbot.test.unit.test_www_endpointmatchers.ViewBuildsEndpointMatcherBranch.test_build
-------------------------------------------------------------------------------
Ran 5255 tests in 85.205s

PASSED (skips=238, successes=5017)
building '/nix/store/h3rs4shs00y8isb4qrj5wdpdq853zzf6-wrapped-buildbot-1.0.0.drv'...
'/nix/store/fwr72jknsp9rzijnk2awz7j3djw81lmw-wrapped-buildbot-1.0.0/lib' -> '/nix/store/qdqblqs1cg2kcbrhapab3ii16d0330cm-buildbot-1.0.0/lib'
```
