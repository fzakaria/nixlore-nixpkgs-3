From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages: fix some broken builds
Date: Thu, 13 Sep 2018 17:20:53 +0000
Message-ID: <46608.c421085210@nixpkgs.nixlore.dev>
In-Reply-To: <46608@nixpkgs.nixlore.dev>
References: <46608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46608#issuecomment-421085210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46608&attempt_id=8e5573ba-9de3-4732-bf64-1f0f517462e8)

Attempted: python27Packages.flask-pymongo, python36Packages.flask-pymongo, python27Packages.pytest-rerunfailures, python36Packages.pytest-rerunfailures, python36Packages.wordfreq

Partial log (click to expand)
```
tests/test_chinese.py ...                                                [ 25%]
tests/test_general.py ...............                                    [ 87%]
tests/test_transliteration.py ...                                        [100%]

=================== 24 passed, 9 deselected in 18.00 seconds ===================
/nix/store/9y2w7vzaac69p2s7h0h40w3nn37cswys-python2.7-Flask-PyMongo-2.1.0
/nix/store/ps35bis0dp7jkp74jy6w390ip16d10w3-python3.6-Flask-PyMongo-2.1.0
/nix/store/yxzzb4a7kgn119mwz10rs2a80ln6ks3g-python2.7-pytest-rerunfailures-4.1
/nix/store/rya49ai9wda64ggrmpd7wgp8hhzmmiwf-python3.6-pytest-rerunfailures-4.1
/nix/store/i96bndj2rlpdw10ic3lgnh3bsdznszcr-python3.6-wordfreq-2.2.0
```
