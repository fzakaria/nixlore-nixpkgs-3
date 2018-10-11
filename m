From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.filterpy: init at 1.4.5
Date: Thu, 11 Oct 2018 20:40:31 +0000
Message-ID: <48192.c429110635@nixpkgs.nixlore.dev>
In-Reply-To: <48192@nixpkgs.nixlore.dev>
References: <48192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48192#issuecomment-429110635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48192&attempt_id=d2fc89a6-4420-427a-9a91-40bee64fd5fb)

Attempted: python2Packages.filterpy, python3Packages.filterpy

Partial log (click to expand)
```
filterpy/stats/tests/test_stats.py ....                                  [100%]

========================= 65 passed in 220.60 seconds ==========================
pytestcachePhase
filterpy/stats/tests/test_stats.py ....                                  [100%]

========================= 65 passed in 223.01 seconds ==========================
pytestcachePhase
/nix/store/33vf0lsi0dg9fxgcwi5k8hp8bdzy2pi7-python2.7-filterpy-1.4.5
/nix/store/n533m2xy0hazf8nf0p98jc69g5bsc0lw-python3.6-filterpy-1.4.5
```
