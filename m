From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.schedule: 0.3.2 -> 0.5.0
Date: Wed, 24 Oct 2018 06:23:08 +0000
Message-ID: <48955.c432528100@nixpkgs.nixlore.dev>
In-Reply-To: <48955@nixpkgs.nixlore.dev>
References: <48955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48955#issuecomment-432528100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48955&attempt_id=532b6327-1f41-4f8a-b5d2-7d90b5467cc8)

Attempted: python36Packages.schedule

Partial log (click to expand)
```
test_time_units (test_schedule.SchedulerTests) ... ok
test_to_string (test_schedule.SchedulerTests) ... ok
test_to_string_functools_partial_job_func (test_schedule.SchedulerTests) ... ok
test_to_string_lambda_job_func (test_schedule.SchedulerTests) ... ok

----------------------------------------------------------------------
Ran 22 tests in 0.031s

OK
/nix/store/z3jgj873kqnx6hv11ldp03ryq26p66p7-python3.6-schedule-0.5.0
```
