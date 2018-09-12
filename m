From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 0.19.0 -> 0.21.2
Date: Wed, 12 Sep 2018 08:06:46 +0000
Message-ID: <46563.c420552990@nixpkgs.nixlore.dev>
In-Reply-To: <46563@nixpkgs.nixlore.dev>
References: <46563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46563#issuecomment-420552990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46563&attempt_id=f52649fb-e53a-46aa-b69e-da7161a678c3)

Attempted: python3Packages.python-language-server, python2Packages.python-language-server

Partial log (click to expand)
```
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    1688    209    88%
Coverage HTML written to dir htmlcov

==================== 67 passed, 5 skipped in 28.42 seconds =====================
2018-09-12 08:06:43,024 UTC - DEBUG - pyls.python_ls - parent process 1 is still alive
/nix/store/7yl0bi5nk9jqarr7hi7fp763g0k57q5i-python3.6-python-language-server-0.21.2
/nix/store/qyq3ylkypq0d7yd3ybrz84b1q3hcfv1j-python2.7-python-language-server-0.21.2
```
