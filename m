From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyramid_multiauth: 0.8.0 -> 0.9.0
Date: Wed, 24 Oct 2018 10:51:40 +0000
Message-ID: <48989.c432608966@nixpkgs.nixlore.dev>
In-Reply-To: <48989@nixpkgs.nixlore.dev>
References: <48989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48989#issuecomment-432608966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48989&attempt_id=661df352-66f2-4332-84f5-88fc653d976d)

Attempted: python36Packages.pyramid_multiauth

Partial log (click to expand)
```
test_stacking_of_effective_principals_with_groupfinder (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok
test_stacking_of_remember_and_forget (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok
test_stacking_of_unauthenticated_userid (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok

----------------------------------------------------------------------
Ran 17 tests in 0.083s

OK
pytestcachePhase
/nix/store/9ggn80xhk3jbyx24h4zryad8j0vjhqvy-python3.6-pyramid_multiauth-0.9.0
```
