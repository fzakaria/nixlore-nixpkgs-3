From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-hosts: init at 0.4.1
Date: Sun, 10 Jun 2018 18:24:08 +0000
Message-ID: <41804.c396070334@nixpkgs.nixlore.dev>
In-Reply-To: <41804@nixpkgs.nixlore.dev>
References: <41804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41804#issuecomment-396070334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41804&attempt_id=8ffd5ad8-37b5-419f-9aac-c3444b53c226)

Attempted: pythonPackages.python-hosts, python3Packages.python-hosts

Partial log (click to expand)
```
platform darwin -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python3.6-python-hosts-0.4.1.drv-0/python-hosts-0.4.1, inifile:
plugins: cov-2.5.1
collected 7 items

tests/test_utils.py .......                                              [100%]

=========================== 7 passed in 0.04 seconds ===========================
/nix/store/1x98bw7pdd9by4s5far7yjhf23nsg0yj-python2.7-python-hosts-0.4.1
/nix/store/q8wjlz4rc0v13w1a0xzavdqpm9h1mgwa-python3.6-python-hosts-0.4.1
```
