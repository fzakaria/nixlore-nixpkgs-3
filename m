From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: init at 0.9.3
Date: Tue, 27 Feb 2018 14:26:39 +0000
Message-ID: <35569.c368895003@nixpkgs.nixlore.dev>
In-Reply-To: <35569@nixpkgs.nixlore.dev>
References: <35569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35569#issuecomment-368895003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35569&attempt_id=7d04d477-24e9-4ed7-b595-593665a03ce3)

Partial log (click to expand)
```
tests/conftest.py .                                                      [  0%]
tests/test_config.py ....................                                [ 15%]
tests/test_diceware.py ...................................               [ 41%]
tests/test_logger.py ....                                                [ 44%]
tests/test_manpage.py .                                                  [ 45%]
tests/test_random_sources.py ...................................         [ 71%]
tests/test_wordlist.py ......................................            [100%]

========================== 134 passed in 1.24 seconds ==========================
/nix/store/l6p26zsmg939liqg4s27bpiw0dlwl41j-diceware-0.9.3
```
