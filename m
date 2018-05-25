From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Fri, 25 May 2018 10:08:50 +0000
Message-ID: <41061.c392006988@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-392006988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=988df762-c270-4e99-88c9-9b1b92b4c95c)

Attempted: python.pkgs.python-language-server, python3.pkgs.python-language-server

Partial log (click to expand)
```
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    2051    219    89%
Coverage HTML written to dir htmlcov

===================== 89 passed, 5 skipped in 6.71 seconds =====================
/nix/store/xb3hx7kns3sfnv447m8jilsyygfghcli-python2.7-python-language-server-0.18.0
/nix/store/hk8xkdqj3fcjjzklz9qmbw67slx5ipg9-python3.6-python-language-server-0.18.0
```
