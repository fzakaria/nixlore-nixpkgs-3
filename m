From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.filterpy: init at 1.4.5
Date: Thu, 11 Oct 2018 20:37:56 +0000
Message-ID: <48192.c429109831@nixpkgs.nixlore.dev>
In-Reply-To: <48192@nixpkgs.nixlore.dev>
References: <48192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48192#issuecomment-429109831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48192&attempt_id=64e4777c-114d-4062-bebe-c834b706a672)

Attempted: python2Packages.filterpy, python3Packages.filterpy

Partial log (click to expand)
```
filterpy/stats/tests/test_stats.py ....                                  [100%]

========================== 65 passed in 61.38 seconds ==========================
pytestcachePhase
filterpy/stats/tests/test_stats.py ....                                  [100%]

========================== 65 passed in 63.75 seconds ==========================
pytestcachePhase
/nix/store/5jc9r63ffih2v9z10fah3lp9vqj5zlmg-python2.7-filterpy-1.4.5
/nix/store/769ydgdkwym142pf8r1d60dipdzzbpxn-python3.6-filterpy-1.4.5
```
