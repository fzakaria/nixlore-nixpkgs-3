From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.filterpy: init at 1.4.5
Date: Thu, 11 Oct 2018 20:38:27 +0000
Message-ID: <48192.c429109989@nixpkgs.nixlore.dev>
In-Reply-To: <48192@nixpkgs.nixlore.dev>
References: <48192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48192#issuecomment-429109989
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48192&attempt_id=09aba4e7-a808-4227-bb7e-3f1f0ac35009)

Attempted: python2Packages.filterpy, python3Packages.filterpy

Partial log (click to expand)
```
filterpy/kalman/tests/test_sqrtkf.py .                                   [ 63%]
filterpy/kalman/tests/test_ukf.py .............                          [ 83%]
filterpy/leastsq/tests/test_lsq.py ......                                [ 92%]
filterpy/memory/tests/test_fading_memory.py .                            [ 93%]
filterpy/stats/tests/test_stats.py ....                                  [100%]

========================== 65 passed in 52.61 seconds ==========================
pytestcachePhase
/nix/store/5yf76milfxfp55qiixz8r0ydlgjysdbm-python2.7-filterpy-1.4.5
/nix/store/vkicm6305542j4jlid0v4f4cpmlqqjax-python3.6-filterpy-1.4.5
```
