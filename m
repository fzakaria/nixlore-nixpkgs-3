From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyramid_multiauth: 0.8.0 -> 0.9.0
Date: Wed, 24 Oct 2018 10:51:36 +0000
Message-ID: <48989.c432608953@nixpkgs.nixlore.dev>
In-Reply-To: <48989@nixpkgs.nixlore.dev>
References: <48989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48989#issuecomment-432608953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48989&attempt_id=0d557018-8ceb-4598-a1a8-ef2a6ee41c61)

Attempted: python36Packages.pyramid_multiauth

Partial log (click to expand)
```
test_stacking_of_effective_principals_with_groupfinder (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok
test_stacking_of_remember_and_forget (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok
test_stacking_of_unauthenticated_userid (pyramid_multiauth.tests.MultiAuthPolicyTests) ... ok

----------------------------------------------------------------------
Ran 17 tests in 0.176s

OK
pytestcachePhase
/nix/store/ygiw0wzhzmzgnydynyif4509sp290wis-python3.6-pyramid_multiauth-0.9.0
```
