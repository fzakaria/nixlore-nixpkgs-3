From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Wed, 18 Jul 2018 00:33:06 +0000
Message-ID: <43627.c405771228@nixpkgs.nixlore.dev>
In-Reply-To: <43627@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#issuecomment-405771228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43627&attempt_id=f3ceefd3-fffd-424f-93f5-ce6ec2e7611f)

Attempted: python2Packages.pytest, python2Packages.hypothesis

Partial log (click to expand)
```
test_can_generate_interval_endpoints[-1.0-0.0] passed 1 out of the required 1 times. Success!
test_can_generate_interval_endpoints[-2.22507385851e-308-2.22507385851e-308] passed 1 out of the required 1 times. Success!
test_half_bounded_generates_endpoint passed 1 out of the required 1 times. Success!
test_can_find_unique_lists_of_non_set_order passed 1 out of the required 1 times. Success!

===End Flaky Test Report===

================== 1856 passed, 3 skipped in 1817.34 seconds ===================
/nix/store/vzj89gvgd3b385qhvzyxh4x5yi3nwil5-python2.7-pytest-3.6.2
/nix/store/28k2apc0nlaxn62c3v8a8yc8acliia05-python2.7-hypothesis-3.45.2
```
