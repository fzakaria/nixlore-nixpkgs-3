From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.zodb: fix tests
Date: Thu, 13 Sep 2018 11:44:58 +0000
Message-ID: <46602.c420978199@nixpkgs.nixlore.dev>
In-Reply-To: <46602@nixpkgs.nixlore.dev>
References: <46602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46602#issuecomment-420978199
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46602&attempt_id=0063f474-894b-45a5-bf49-2f6e37dac988)

Attempted: python36Packages.zodb, python27Packages.zodb, vulnix

Partial log (click to expand)
```
test_quick_ignores_checksums (ZODB.scripts.tests.test_repozo.Test_do_verify) ... ok
test_quick_ignores_checksums_gzip (ZODB.scripts.tests.test_repozo.Test_do_verify) ... ok

----------------------------------------------------------------------
Ran 1164 tests in 120.880s

OK
/nix/store/8spksq84jj3n0p578ssc050azzxk9iwc-python3.6-ZODB-5.4.0
/nix/store/s4jvppas40cd860jki6wnpmdyshkld0h-python2.7-ZODB-5.4.0
/nix/store/vscda9p106xzbjf4m10yl5sqpal7d0sd-vulnix-1.7.1
```
