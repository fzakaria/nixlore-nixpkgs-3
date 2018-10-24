From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.icalendar: 3.9.0 -> 4.0.3
Date: Wed, 24 Oct 2018 16:40:34 +0000
Message-ID: <49043.c432734063@nixpkgs.nixlore.dev>
In-Reply-To: <49043@nixpkgs.nixlore.dev>
References: <49043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49043#issuecomment-432734063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49043&attempt_id=7ee1dd26-e038-4c70-a4be-88cee98bf80f)

Attempted: python36Packages.icalendar

Partial log (click to expand)
```
test_issue_82 (icalendar.tests.test_fixed_issues.TestIssues)
Issue #82 - vBinary __repr__ called rather than to_ical from ... ok
test_recurrence_exdates_multiple_lines (icalendar.tests.test_recurrence.TestRecurrence) ... ok
test_recurrence_exdates_one_line (icalendar.tests.test_recurrence.TestRecurrence) ... ok

----------------------------------------------------------------------
Ran 95 tests in 0.538s

OK (expected failures=1)
/nix/store/2z7snmvaa1g2ki173j8n0mfmf1cy6wi8-python3.6-icalendar-4.0.3
```
