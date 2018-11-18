From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pytest-timeout: 1.3.2 -> 1.3.3
Date: Sun, 18 Nov 2018 16:05:43 +0000
Message-ID: <50601.c439703866@nixpkgs.nixlore.dev>
In-Reply-To: <50601@nixpkgs.nixlore.dev>
References: <50601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50601#issuecomment-439703866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50601&attempt_id=62ce88bb-022d-4617-aa04-cc734382573b)

Attempted: python36Packages.pytest-timeout

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/pytest-timeout-1.3.3, inifile: tox.ini
plugins: timeout-1.3.3
collected 35 items

test_pytest_timeout.py ...................................               [100%]

========================== 35 passed in 99.60 seconds ==========================
pytestcachePhase
/nix/store/m3ay4c9bymkps51i9qd3z4ljcj57pafk-python3.6-pytest-timeout-1.3.3
```
