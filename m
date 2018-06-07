From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Thu, 07 Jun 2018 05:08:45 +0000
Message-ID: <41614.c395294634@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-395294634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41614&attempt_id=50296df1-bbd6-4ba8-821a-9eedc2d5d01b)

Attempted: flent

Partial log (click to expand)
```
test_create_timeseries (unittests.test_plotters.TestPlotters) ... ok
test_create_timeseries_combine (unittests.test_plotters.TestPlotters) ... ok
test_load_tests (unittests.test_tests.TestTests) ... ok

----------------------------------------------------------------------
Ran 26 tests in 4.563s

OK
postPatchMkspecs
/nix/store/5z6i0bd4r248jahlhl9fmbl9b19m6c9d-flent-1.2.2
```
