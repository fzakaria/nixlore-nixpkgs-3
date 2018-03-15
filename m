From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diff_cover: fix build
Date: Thu, 15 Mar 2018 11:55:38 +0000
Message-ID: <36934.c373351597@nixpkgs.nixlore.dev>
In-Reply-To: <36934@nixpkgs.nixlore.dev>
References: <36934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36934#issuecomment-373351597
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36934&attempt_id=e82b0308-18db-4279-ac15-abd9764ea1cb)

Attempted: python2.pkgs.diff_cover, python3.pkgs.diff_cover

Partial log (click to expand)
```
test_quality (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok
test_quality_error (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok
test_quality_pregenerated_report (diff_cover.tests.test_violations_reporter.pycodestyleQualityReporterTest) ... ok

----------------------------------------------------------------------
Ran 219 tests in 41.018s

OK
/nix/store/pizmd4avjb93pc2hlic0jcsmy0242i59-python2.7-diff_cover-1.0.2
/nix/store/dcarvgbw3ac32f3i8c984ahjg8mmh881-python3.6-diff_cover-1.0.2
```
