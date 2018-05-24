From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python.pkgs.python-language-server: init at 0.18.0
Date: Thu, 24 May 2018 23:35:39 +0000
Message-ID: <41061.c391897500@nixpkgs.nixlore.dev>
In-Reply-To: <41061@nixpkgs.nixlore.dev>
References: <41061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41061#issuecomment-391897500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41061&attempt_id=1b2b8d26-ba45-4ded-ad46-c1dd8cd76e07)

Attempted: python.pkgs.python-language-server

Partial log (click to expand)
```
test/test_language_server.py               28      0   100%
test/test_uris.py                          17      2    88%
test/test_utils.py                         56      0   100%
test/test_workspace.py                     33      0   100%
-----------------------------------------------------------
TOTAL                                    2051    223    89%
Coverage HTML written to dir htmlcov

===================== 89 passed, 5 skipped in 4.75 seconds =====================
/nix/store/fqljfgw54v8zzija2jmw8qv8wsr0rrlc-python2.7-python-language-server-0.18.0
```
