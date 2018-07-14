From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.cmd2: 0.8.0 -> 0.9.1
Date: Sat, 14 Jul 2018 19:44:52 +0000
Message-ID: <41934.c405045518@nixpkgs.nixlore.dev>
In-Reply-To: <41934@nixpkgs.nixlore.dev>
References: <41934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41934#issuecomment-405045518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41934&attempt_id=6283d131-c14e-4504-8474-1a0573bfdfe6)

Attempted: python36Packages.cmd2_9, python36Packages.cmd2_8, python27Packages.cmd2_8

Partial log (click to expand)
```
.......................                                                  [ 60%]
tests/test_parsing.py .................................................. [ 72%]
.................................................................        [ 87%]
tests/test_pyscript.py ........................                          [ 93%]
tests/test_transcript.py ...........................                     [100%]

==================== 407 passed, 10 skipped in 1.72 seconds ====================
/nix/store/gajy9rwljig2x7kq4k7c3h437v00r6xz-python3.6-cmd2-0.9.1
/nix/store/pv2frp0bq8xwa3fi3pxa7dqd7x9vc9vs-python3.6-cmd2-0.8.0
/nix/store/01j34rdk3hjlbbcara52y0986xnds7hv-python2.7-cmd2-0.8.0
```
