From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uncompyle6: 3.2.3 -> 3.2.4
Date: Fri, 09 Nov 2018 00:22:47 +0000
Message-ID: <49961.c437205355@nixpkgs.nixlore.dev>
In-Reply-To: <49961@nixpkgs.nixlore.dev>
References: <49961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49961#issuecomment-437205355
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49961&attempt_id=2cbd4202-e092-46be-b08a-74209f6bca5e)

Attempted: python36Packages.uncompyle6

Partial log (click to expand)
```
pytest/test_fjt.py .                                                     [ 24%]
pytest/test_fstring.py ....                                              [ 37%]
pytest/test_function_call.py ssssssssssssss                              [ 86%]
pytest/test_pysource.py ..                                               [ 93%]
pytest/test_single_compile.py s                                          [ 96%]
pytest/test_token.py .                                                   [100%]

==================== 14 passed, 15 skipped in 10.94 seconds ====================
pytestcachePhase
/nix/store/gfgk45lgg2xnc8i0ai9c353wsp6mjfhz-python3.6-uncompyle6-3.2.4
```
