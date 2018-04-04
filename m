From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.rootpy: fix build (tests)
Date: Wed, 04 Apr 2018 21:44:30 +0000
Message-ID: <38441.c378755193@nixpkgs.nixlore.dev>
In-Reply-To: <38441@nixpkgs.nixlore.dev>
References: <38441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38441#issuecomment-378755193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38441&attempt_id=0bba770b-ead9-46cf-9096-b781e4807e83)

Attempted: python27Packages.rootpy

Partial log (click to expand)
```
rootpy/tree/tests/test_cut.py .                                          [ 81%]
rootpy/tree/tests/test_tree.py ............                              [ 91%]
rootpy/tree/tests/test_treetypes.py .                                    [ 92%]
rootpy/utils/tests/test_ext_glob.py .....                                [ 96%]
rootpy/utils/tests/test_hook.py ..                                       [ 98%]
rootpy/utils/tests/test_module_facade.py ..                              [100%]

============================== 5 tests deselected ==============================
============ 120 passed, 1 skipped, 5 deselected in 233.30 seconds =============
/nix/store/ah88xwq1js1jb22bknryjk08bcbkf64i-python2.7-rootpy-1.0.1
```
