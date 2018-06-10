From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-hosts: init at 0.4.1
Date: Sun, 10 Jun 2018 18:23:48 +0000
Message-ID: <41804.c396070311@nixpkgs.nixlore.dev>
In-Reply-To: <41804@nixpkgs.nixlore.dev>
References: <41804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41804#issuecomment-396070311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41804&attempt_id=3f0235ca-8f0b-4bca-9fa2-44f050471a0c)

Attempted: pythonPackages.python-hosts, python3Packages.python-hosts

Partial log (click to expand)
```
platform linux -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /build/python-hosts-0.4.1, inifile:
plugins: cov-2.5.1
collected 7 items

tests/test_utils.py .......                                              [100%]

=========================== 7 passed in 0.19 seconds ===========================
/nix/store/w6d1fdhsd7kfwvmd4bdcnlvfq5s56jk3-python2.7-python-hosts-0.4.1
/nix/store/0246311ilzid9ihmrvnq1jsv2gg5z9qn-python3.6-python-hosts-0.4.1
```
