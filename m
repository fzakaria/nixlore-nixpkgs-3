From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 1.1.1 -> 1.2.0, fix build
Date: Tue, 03 Jul 2018 07:10:09 +0000
Message-ID: <42899.c402035828@nixpkgs.nixlore.dev>
In-Reply-To: <42899@nixpkgs.nixlore.dev>
References: <42899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42899#issuecomment-402035828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42899&attempt_id=b892c05c-7ad9-433a-b75f-a76cf0496dfc)

Attempted: buildbot, buildbot-worker, buildbot-pkg, buildbot-ui, buildbot-full

Partial log (click to expand)
```

buildbot.test.unit.test_www_endpointmatchers.ViewBuildsEndpointMatcherBranch.test_build
-------------------------------------------------------------------------------
Ran 5272 tests in 81.175s

PASSED (skips=237, successes=5035)
building '/nix/store/l54df0mfgyxb007i17ddgw1v5xk7m5yw-wrapped-buildbot-1.2.0.drv'...
building '/nix/store/yqpsvnmbxj1mx0xpbqgq338ypq5yjfff-wrapped-buildbot-1.2.0.drv'...
'/nix/store/zl17wkldwc2zn6r0cfnnmw7dvcapjhjj-wrapped-buildbot-1.2.0/lib' -> '/nix/store/9lhaj26ca9jjvsg4vjbjsm7kns4in2xm-buildbot-1.2.0/lib'
'/nix/store/gq6k54aqwb58xvx6zvxlnsrqha5cr6sv-wrapped-buildbot-1.2.0/lib' -> '/nix/store/9lhaj26ca9jjvsg4vjbjsm7kns4in2xm-buildbot-1.2.0/lib'
```
