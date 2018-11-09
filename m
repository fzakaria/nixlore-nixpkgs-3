From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uncompyle6: 3.2.3 -> 3.2.4
Date: Fri, 09 Nov 2018 00:23:13 +0000
Message-ID: <49961.c437205453@nixpkgs.nixlore.dev>
In-Reply-To: <49961@nixpkgs.nixlore.dev>
References: <49961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49961#issuecomment-437205453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49961&attempt_id=c1d84389-bac5-47ee-8183-ad8dcf08c9cb)

Attempted: python36Packages.uncompyle6

Partial log (click to expand)
```
pytest/test_fjt.py .                                                     [ 24%]
pytest/test_fstring.py ....                                              [ 37%]
pytest/test_function_call.py ssssssssssssss                              [ 86%]
pytest/test_pysource.py ..                                               [ 93%]
pytest/test_single_compile.py s                                          [ 96%]
pytest/test_token.py .                                                   [100%]

==================== 14 passed, 15 skipped in 11.81 seconds ====================
pytestcachePhase
/nix/store/9r98l2cklbl2pffj0ish7639s65k2q2w-python3.6-uncompyle6-3.2.4
```
