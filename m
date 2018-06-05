From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Tue, 05 Jun 2018 07:21:41 +0000
Message-ID: <41328.c394607883@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394607883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41328&attempt_id=d20002d3-0aff-4e8c-bf68-dd20b3b941dd)

Attempted: python36Packages.voluptuous-serialize

Partial log (click to expand)
```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile: setup.cfg
collected 10 items

tests/test_lib.py ..........                                             [100%]

========================== 10 passed in 0.03 seconds ===========================
/nix/store/5jhx2f95p9yaja316bq1dl8h09yl8149-python3.6-voluptuous-serialize-2018-03-10
```
