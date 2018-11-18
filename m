From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-timeout: 1.3.2 -> 1.3.3
Date: Sun, 18 Nov 2018 16:04:13 +0000
Message-ID: <50601.c439703732@nixpkgs.nixlore.dev>
In-Reply-To: <50601@nixpkgs.nixlore.dev>
References: <50601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50601#issuecomment-439703732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50601&attempt_id=c801da7a-4095-4d35-88b6-c40da78980b5)

Attempted: python36Packages.pytest-timeout

Partial log (click to expand)
```
platform darwin -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /private/tmp/nix-build-python3.6-pytest-timeout-1.3.3.drv-0/pytest-timeout-1.3.3, inifile: tox.ini
plugins: timeout-1.3.3
collected 35 items

test_pytest_timeout.py ...................................               [100%]

========================== 35 passed in 56.14 seconds ==========================
pytestcachePhase
/nix/store/zm3xrqgv9784n8qaff4f38135sgxdicg-python3.6-pytest-timeout-1.3.3
```
