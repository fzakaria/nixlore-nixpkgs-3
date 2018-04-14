From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosage: Fix tests
Date: Sat, 14 Apr 2018 07:11:32 +0000
Message-ID: <38921.c381309434@nixpkgs.nixlore.dev>
In-Reply-To: <38921@nixpkgs.nixlore.dev>
References: <38921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38921#issuecomment-381309434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38921&attempt_id=d4e0db1e-7adf-4e05-a3e4-a3ce0187f4a5)

Attempted: dosage

Partial log (click to expand)
```

tests/test_comicnames.py .                                               [  3%]
tests/test_dosage.py ..........                                          [ 36%]
tests/test_scraper.py ....                                               [ 50%]
tests/test_singletoninstance.py ...                                      [ 60%]
tests/test_util.py ...........                                           [ 96%]
tests/test_vote.py .                                                     [100%]

========================== 30 passed in 10.33 seconds ==========================
/nix/store/7y3bn7yyc4krfgf1x9g9s7lylxpjfnzn-dosage-2018.04.08
```
