From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uncompyle6: 3.2.3 -> 3.2.4
Date: Fri, 09 Nov 2018 00:23:00 +0000
Message-ID: <49961.c437205414@nixpkgs.nixlore.dev>
In-Reply-To: <49961@nixpkgs.nixlore.dev>
References: <49961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49961#issuecomment-437205414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49961&attempt_id=cb0ebb5c-0c4f-44bd-955f-6270f94d2675)

Attempted: python36Packages.uncompyle6

Partial log (click to expand)
```
pytest/test_fjt.py .                                                     [ 24%]
pytest/test_fstring.py ....                                              [ 37%]
pytest/test_function_call.py ssssssssssssss                              [ 86%]
pytest/test_pysource.py ..                                               [ 93%]
pytest/test_single_compile.py s                                          [ 96%]
pytest/test_token.py .                                                   [100%]

==================== 14 passed, 15 skipped in 23.95 seconds ====================
pytestcachePhase
/nix/store/9cy11bhdiqgr251qhdrirrw1gch75k8i-python3.6-uncompyle6-3.2.4
```
