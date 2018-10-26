From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ftfy: 4.4.3 -> 5.3.0
Date: Fri, 26 Oct 2018 20:55:36 +0000
Message-ID: <49033.c433540814@nixpkgs.nixlore.dev>
In-Reply-To: <49033@nixpkgs.nixlore.dev>
References: <49033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49033#issuecomment-433540814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49033&attempt_id=0166c4b0-71b3-41fc-9890-f5ecd53ff3ed)

Attempted: python3Packages.wordfreq

Partial log (click to expand)
```
collected 33 items / 9 deselected

tests/test_at_sign.py ...                                                [ 12%]
tests/test_chinese.py ...                                                [ 25%]
tests/test_general.py ...............                                    [ 87%]
tests/test_transliteration.py ...                                        [100%]

=================== 24 passed, 9 deselected in 5.13 seconds ====================
pytestcachePhase
/nix/store/47wnv11x8509rz305gfgjxrz2xf0ri0p-python3.6-wordfreq-2.2.0
```
