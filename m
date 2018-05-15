From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Tue, 15 May 2018 21:31:39 +0000
Message-ID: <39120.c389320203@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-389320203
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39120&attempt_id=905d4a1f-df53-4839-9f76-aaed96de3dad)

Attempted: python2.pkgs.uproot, python3.pkgs.uproot

Partial log (click to expand)
```
test_issue74 (tests.test_issues.TestIssues) ... ok
test_issue76 (tests.test_issues.TestIssues) ... ok
test_issue79 (tests.test_issues.TestIssues) ... ok

----------------------------------------------------------------------
Ran 74 tests in 7.619s

OK
/nix/store/pff88w2kvarhm3ysj796g7i7m0cy2l2c-python2.7-uproot-2.8.23
/nix/store/bbf4pavmbjm0ghzsdf7311mqkgbzgyd8-python3.6-uproot-2.8.23
```
