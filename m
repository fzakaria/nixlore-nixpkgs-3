From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Thu, 24 May 2018 23:35:36 +0000
Message-ID: <41061.c391897496@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-391897496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=ef7b88dc-9e00-464e-a73c-b5830c35987e)

Attempted: python.pkgs.python-language-server

Partial log (click to expand)
```
test/test_language_server.py               28      0   100%
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    2051    219    89%
Coverage HTML written to dir htmlcov

===================== 89 passed, 5 skipped in 6.44 seconds =====================
/nix/store/2b0y9mi9l7h4n7x1yykznljsmj47x0m5-python2.7-python-language-server-0.18.0
```
