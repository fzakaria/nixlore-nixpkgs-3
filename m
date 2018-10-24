From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.prawcore: 0.15.0 -> 1.0.0
Date: Wed, 24 Oct 2018 07:40:47 +0000
Message-ID: <48967.c432547585@nixpkgs.nixlore.dev>
In-Reply-To: <48967@nixpkgs.nixlore.dev>
References: <48967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48967#issuecomment-432547585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48967&attempt_id=78614bb0-0cb3-493e-9db1-6d1101646ba7)

Attempted: python36Packages.prawcore

Partial log (click to expand)
```
test_update__delay_full_time_with_negative_remaining (tests.test_rate_limit.RateLimiterTest) ... ok
test_update__delay_full_time_with_zero_remaining (tests.test_rate_limit.RateLimiterTest) ... ok
test_update__no_change_without_headers (tests.test_rate_limit.RateLimiterTest) ... ok
test_update__values_change_without_headers (tests.test_rate_limit.RateLimiterTest) ... ok

----------------------------------------------------------------------
Ran 90 tests in 1.429s

OK
/nix/store/pv5q7q9i63hkyh1sdhkik5i41zm06y4r-python3.6-prawcore-1.0.0
```
