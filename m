From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pyls-black: init at 0.2.1
Date: Fri, 10 Aug 2018 12:30:23 +0000
Message-ID: <44869.c412067965@nixpkgs.nixlore.dev>
In-Reply-To: <44869@nixpkgs.nixlore.dev>
References: <44869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44869#issuecomment-412067965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44869&attempt_id=37513f26-ae19-490e-ace9-21fd88dbadf3)

Attempted: python3.pkgs.pyls-mypy, python3.pkgs.pyls-isort

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.6.3, py-1.5.4, pluggy-0.6.0
rootdir: /build/source, inifile:
plugins: cov-2.5.1
collected 4 items

test/test_plugin.py ....                                                 [100%]

========================== 4 passed in 12.04 seconds ===========================
/nix/store/2spyhi87h892aq6c40l64vlmkscssrha-python3.6-pyls-mypy-0.1.3
/nix/store/izga865870aj4sc3nz4i36wq5vlvqyih-python3.6-pyls-isort-0.1.1
```
