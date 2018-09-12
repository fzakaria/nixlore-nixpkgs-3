From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 0.19.0 -> 0.21.2
Date: Wed, 12 Sep 2018 08:05:56 +0000
Message-ID: <46563.c420552752@nixpkgs.nixlore.dev>
In-Reply-To: <46563@nixpkgs.nixlore.dev>
References: <46563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46563#issuecomment-420552752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46563&attempt_id=54f6fb56-7ff4-41ae-8374-b89e84ea63d3)

Attempted: python3Packages.python-language-server, python2Packages.python-language-server

Partial log (click to expand)
```
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    1688    209    88%
Coverage HTML written to dir htmlcov

===================== 67 passed, 5 skipped in 7.67 seconds =====================
/nix/store/as79pjwkwardw59xq23j0nsph51xhwwp-python3.6-python-language-server-0.21.2
/nix/store/19pjs01f2w56628j0wfdf7w658c3x2f8-python2.7-python-language-server-0.21.2
```
