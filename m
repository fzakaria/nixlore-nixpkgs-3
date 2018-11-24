From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyCA: init at 2.1
Date: Sat, 24 Nov 2018 10:46:17 +0000
Message-ID: <50834.c441358803@nixpkgs.nixlore.dev>
In-Reply-To: <50834@nixpkgs.nixlore.dev>
References: <50834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50834#issuecomment-441358803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50834&attempt_id=fea89d62-7f94-4094-8688-50cc30c47640)

Attempted: pyCA

Partial log (click to expand)
```
test_servicestate (tests.test_db.TestPycaDb) ... ok
test_status (tests.test_db.TestPycaDb) ... ok
test_get_schedule (tests.test_schedule.TestPycaCapture) ... ok
test_run (tests.test_schedule.TestPycaCapture) ... ok

----------------------------------------------------------------------
Ran 33 tests in 5.163s

OK
/nix/store/6223irp3yi7nz7dbrvfm9kqwzkr61r50-pyca-2.1
```
