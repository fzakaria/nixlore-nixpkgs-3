From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.persistent: fix build
Date: Sat, 08 Sep 2018 13:07:31 +0000
Message-ID: <46364.c419640877@nixpkgs.nixlore.dev>
In-Reply-To: <46364@nixpkgs.nixlore.dev>
References: <46364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46364#issuecomment-419640877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46364&attempt_id=bc7720ec-0aba-4910-b141-52c0bcf8527d)

Attempted: python2.pkgs.persistent, python3.pkgs.persistent

Partial log (click to expand)
```
test___eq___w_rhs_gone_target_not_in_jar (persistent.tests.test_wref.WeakRefTests) ... ok
test___hash___w_target (persistent.tests.test_wref.WeakRefTests) ... ok
test___hash___wo_target (persistent.tests.test_wref.WeakRefTests) ... ok
test_ctor_target_w_jar (persistent.tests.test_wref.WeakRefTests) ... ok
test_ctor_target_wo_jar (persistent.tests.test_wref.WeakRefTests) ... ok

----------------------------------------------------------------------
Ran 524 tests in 0.225s

OK
```
