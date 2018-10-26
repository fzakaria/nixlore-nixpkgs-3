From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ftfy: 4.4.3 -> 5.3.0
Date: Fri, 26 Oct 2018 20:55:43 +0000
Message-ID: <49033.c433540851@nixpkgs.nixlore.dev>
In-Reply-To: <49033@nixpkgs.nixlore.dev>
References: <49033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49033#issuecomment-433540851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49033&attempt_id=881d2e63-353e-45a2-8b68-d9a6599ac618)

Attempted: python3Packages.wordfreq

Partial log (click to expand)
```
collected 33 items / 9 deselected

tests/test_at_sign.py ...                                                [ 12%]
tests/test_chinese.py ...                                                [ 25%]
tests/test_general.py ...............                                    [ 87%]
tests/test_transliteration.py ...                                        [100%]

=================== 24 passed, 9 deselected in 4.55 seconds ====================
pytestcachePhase
/nix/store/i6kkijannp8r4g9h4298kcpp2wvnv4hz-python3.6-wordfreq-2.2.0
```
