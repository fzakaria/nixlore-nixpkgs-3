From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.icalendar: 3.9.0 -> 4.0.3
Date: Wed, 24 Oct 2018 16:40:38 +0000
Message-ID: <49043.c432734088@nixpkgs.nixlore.dev>
In-Reply-To: <49043@nixpkgs.nixlore.dev>
References: <49043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49043#issuecomment-432734088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49043&attempt_id=a72eb2c8-64dd-4056-87fa-7714012d85f3)

Attempted: python36Packages.icalendar

Partial log (click to expand)
```
test_create_from_ical (icalendar.tests.test_timezoned.TestTimezoned) ... ok
test_create_to_ical (icalendar.tests.test_timezoned.TestTimezoned) ... ok
test_tzinfo_dateutil (icalendar.tests.test_timezoned.TestTimezoned) ... ok
test_multiple (icalendar.tests.test_multiple.TestMultiple) ... ok

----------------------------------------------------------------------
Ran 95 tests in 0.611s

OK (expected failures=1)
/nix/store/w6n5vhqxghib3azfyj8fbrbxm862vkk8-python3.6-icalendar-4.0.3
```
