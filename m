From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.15.post1 -> 1.0.0
Date: Sat, 17 Feb 2018 07:54:22 +0000
Message-ID: <35061.c366424736@nixpkgs.nixlore.dev>
In-Reply-To: <35061@nixpkgs.nixlore.dev>
References: <35061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35061#issuecomment-366424736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35061&attempt_id=38593c04-9d41-48fd-8e4b-26cca7a2a399)

Partial log (click to expand)
```
[SKIPPED]
ViewBuildsEndpointMatcher is not implemented yet

buildbot.test.unit.test_www_endpointmatchers.ViewBuildsEndpointMatcherBranch.test_build
-------------------------------------------------------------------------------
Ran 5255 tests in 79.405s

PASSED (skips=237, successes=5018)
building '/nix/store/q6d1l2ikmb3mc4h55yxway26wilvpnm4-wrapped-buildbot-1.0.0.drv'...
'/nix/store/054ab6aapi730krgwwy9aslsbhr73hfa-wrapped-buildbot-1.0.0/lib' -> '/nix/store/4rhciwfr7pslzdg75p6xwpn61h52viwn-buildbot-1.0.0/lib'
```
