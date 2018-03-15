From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diff_cover: fix build
Date: Thu, 15 Mar 2018 11:56:26 +0000
Message-ID: <36934.c373351769@nixpkgs.nixlore.dev>
In-Reply-To: <36934@nixpkgs.nixlore.dev>
References: <36934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36934#issuecomment-373351769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36934&attempt_id=da01c5fa-5b2d-442f-87b8-5b44e729fa37)

Attempted: python2.pkgs.diff_cover, python3.pkgs.diff_cover

Partial log (click to expand)
```
test_quality (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok
test_quality_error (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok
test_quality_pregenerated_report (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok

----------------------------------------------------------------------
Ran 219 tests in 73.278s

OK
/nix/store/v8qlvzpbpzhqscdg1slpdk0b6p28a742-python2.7-diff_cover-1.0.2
/nix/store/h9s87mh40npcfy0agk6gfpylp0bpy8ix-python3.6-diff_cover-1.0.2
```
