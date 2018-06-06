From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flent: fix fetchFromGitHub version
Date: Wed, 06 Jun 2018 02:28:02 +0000
Message-ID: <41520.c394919852@nixpkgs.nixlore.dev>
In-Reply-To: <41520@nixpkgs.nixlore.dev>
References: <41520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41520#issuecomment-394919852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41520&attempt_id=15eea082-fb06-4142-b897-f624b1982280)

Attempted: flent

Partial log (click to expand)
```
test_create_timeseries (unittests.test_plotters.TestPlotters) ... ok
test_create_timeseries_combine (unittests.test_plotters.TestPlotters) ... ok
test_load_tests (unittests.test_tests.TestTests) ... ok

----------------------------------------------------------------------
Ran 26 tests in 5.532s

OK
postPatchMkspecs
/nix/store/zjvbiz5di6bfxyqnki2symykia6l0634-flent-1.2.2
```
