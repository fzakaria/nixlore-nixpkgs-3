From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Fri, 25 May 2018 10:06:20 +0000
Message-ID: <41061.c392006352@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-392006352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=b91f38dc-26ad-40dd-bc52-ee24192503d2)

Attempted: python.pkgs.python-language-server, python3.pkgs.python-language-server

Partial log (click to expand)
```
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    2051    219    89%
Coverage HTML written to dir htmlcov

==================== 89 passed, 5 skipped in 22.57 seconds =====================
/nix/store/w1ibly0xybglnvjz81xifrsxjy8rmnin-python2.7-python-language-server-0.18.0
/nix/store/mygidsqwij3hs3l9jiivvpdgfn36sldn-python3.6-python-language-server-0.18.0
```
