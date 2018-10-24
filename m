From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.icalendar: 3.9.0 -> 4.0.3
Date: Wed, 24 Oct 2018 16:40:51 +0000
Message-ID: <49043.c432734159@nixpkgs.nixlore.dev>
In-Reply-To: <49043@nixpkgs.nixlore.dev>
References: <49043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49043#issuecomment-432734159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49043&attempt_id=41ca4da5-3833-401c-a913-c9d59997b693)

Attempted: python36Packages.icalendar

Partial log (click to expand)
```
test if all mappings actually map to valid pytz tzids ... ok
test_windows_timezone (icalendar.tests.test_unit_prop.TestWindowsOlsonMapping)
test that an example ... ok
test_tools_UIDGenerator (icalendar.tests.test_unit_tools.TestTools) ... ok

----------------------------------------------------------------------
Ran 95 tests in 0.330s

OK (expected failures=1)
/nix/store/7iziaggwa30r5xvgrh074qnp8w2d3nc9-python3.6-icalendar-4.0.3
```
