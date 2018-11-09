From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyotp: 2.2.6 -> 2.2.7
Date: Fri, 09 Nov 2018 06:35:18 +0000
Message-ID: <49990.c437264748@nixpkgs.nixlore.dev>
In-Reply-To: <49990@nixpkgs.nixlore.dev>
References: <49990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49990#issuecomment-437264748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49990&attempt_id=040dcbac-be7c-43d8-befa-25efe1f1dc21)

Attempted: python36Packages.pyotp

Partial log (click to expand)
```
test_random_key_generation (test.TOTPExampleValuesFromTheRFC) ... ok
test_validate_totp (test.TOTPExampleValuesFromTheRFC) ... ok
test_validate_totp_with_digit_length (test.TOTPExampleValuesFromTheRFC) ... ok
test_valid_window (test.ValidWindowTest) ... ok

----------------------------------------------------------------------
Ran 19 tests in 0.011s

OK
/nix/store/983yqw9kcapxwwgqa9wixl8zmpjllqf5-python3.6-pyotp-2.2.7
```
