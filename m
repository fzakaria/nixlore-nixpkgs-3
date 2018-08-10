From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pyls-black: init at 0.2.1
Date: Fri, 10 Aug 2018 12:30:54 +0000
Message-ID: <44869.c412068101@nixpkgs.nixlore.dev>
In-Reply-To: <44869@nixpkgs.nixlore.dev>
References: <44869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44869#issuecomment-412068101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44869&attempt_id=87eea75d-52ce-4601-82c1-93d25c8f79a6)

Attempted: python3.pkgs.pyls-mypy, python3.pkgs.pyls-isort

Partial log (click to expand)
```
platform darwin -- Python 3.6.6, pytest-3.6.3, py-1.5.4, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python3.6-pyls-mypy-0.1.3.drv-0/source, inifile:
plugins: cov-2.5.1
collected 4 items

test/test_plugin.py ....                                                 [100%]

=========================== 4 passed in 1.79 seconds ===========================
/nix/store/qga0pw4w3wb1d6l8zg1djjfdxr286ksa-python3.6-pyls-mypy-0.1.3
/nix/store/kiz0kxgkfass6mqi5wx38kj8pd5f067c-python3.6-pyls-isort-0.1.1
```
