From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:04:52 +0000
Message-ID: <50834.c441356640@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441356640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=5788eeea-ea69-47b0-917e-9b31924ad27d)

Attempted: pyCA

Partial log (click to expand)
```
test_servicestate (tests.test_db.TestPycaDb) ... ok
test_status (tests.test_db.TestPycaDb) ... ok
test_get_schedule (tests.test_schedule.TestPycaCapture) ... ok
test_run (tests.test_schedule.TestPycaCapture) ... ok

----------------------------------------------------------------------
Ran 33 tests in 5.553s

OK
/nix/store/b348djhpc8v0brjc99x3064zgnkwiv1x-pyCA-2.1
```
