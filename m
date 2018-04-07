From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 06:12:28 +0000
Message-ID: <38483.c379435502@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379435502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=50545188-7d18-4470-8fbb-4713a1b3dd35)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

Partial log (click to expand)
```

 generated xml file: /tmp/nix-build-python3.6-pytest-flake8-1.0.0.drv-0/pytest-of-nixbld/pytest-0/test_junit_classname0/TEST.xml 
=========================== 1 passed in 0.12 seconds ===========================

================ 1 failed, 13 passed, 1 xfailed in 2.31 seconds ================

builder for ‘/nix/store/pbm9hvl116kla8pl4r8rkhrzn2nm34xs-python3.6-pytest-flake8-1.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/yqxk9dgzjw2377fq0cq6v8zahy4120mv-python3.6-keyring-12.0.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/1cz1casdbbfddyndg8qa4z419rdc15a5-bonfire-unstable-2017-01-19.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/1cz1casdbbfddyndg8qa4z419rdc15a5-bonfire-unstable-2017-01-19.drv’, ‘/nix/store/rhk51w6zs8g5vw89w5hzl0lrmvjfi1a5-OctoPrint-1.3.6.drv’ failed
```
