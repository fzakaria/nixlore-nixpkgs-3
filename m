From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] flent: add manpage + init http-getter
Date: Wed, 13 Jun 2018 14:52:33 +0000
Message-ID: <41614.c396966348@nixpkgs.nixlore.dev>
In-Reply-To: <41614@nixpkgs.nixlore.dev>
References: <41614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41614#issuecomment-396966348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41614&attempt_id=4fcd0cb9-7b8e-4cd1-a069-9776e38b789f)

Attempted: flent, http-getter

Partial log (click to expand)
```
test_create_timeseries_combine (unittests.test_plotters.TestPlotters) ... ok
test_load_tests (unittests.test_tests.TestTests) ... ok

----------------------------------------------------------------------
Ran 26 tests in 4.700s

OK
postPatchMkspecs
/nix/store/sa3zqh70l8g6ija2dqb1ki26vyp6q0aq-flent-1.2.2
/nix/store/53kfkpf2b2mfhcm9xshyd97a6ix3mf2v-http-getter
```
