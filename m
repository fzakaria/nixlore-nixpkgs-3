From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 0.19.0 -> 0.21.2
Date: Wed, 12 Sep 2018 08:05:59 +0000
Message-ID: <46563.c420552759@nixpkgs.nixlore.dev>
In-Reply-To: <46563@nixpkgs.nixlore.dev>
References: <46563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46563#issuecomment-420552759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46563&attempt_id=20c27816-4cf2-406f-9938-41b16bc99310)

Attempted: python3Packages.python-language-server, python2Packages.python-language-server

Partial log (click to expand)
```
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    1688    210    88%
Coverage HTML written to dir htmlcov

===================== 67 passed, 5 skipped in 7.65 seconds =====================
/nix/store/0pcpqpy373z66q6z20rqp5k9rydxzycw-python3.6-python-language-server-0.21.2
/nix/store/q9irv4fnqn3jczm6bjxbijrpm68vahrh-python2.7-python-language-server-0.21.2
```
