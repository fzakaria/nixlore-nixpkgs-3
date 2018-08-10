From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pyls-black: init at 0.2.1
Date: Fri, 10 Aug 2018 12:30:43 +0000
Message-ID: <44869.c412068059@nixpkgs.nixlore.dev>
In-Reply-To: <44869@nixpkgs.nixlore.dev>
References: <44869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44869#issuecomment-412068059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44869&attempt_id=d0247710-73ce-4b82-9d03-8e7466d18b70)

Attempted: python3.pkgs.pyls-mypy, python3.pkgs.pyls-isort

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.6.3, py-1.5.4, pluggy-0.6.0
rootdir: /build/source, inifile:
plugins: cov-2.5.1
collected 4 items

test/test_plugin.py ....                                                 [100%]

========================== 4 passed in 10.13 seconds ===========================
/nix/store/mgqkjdkis0dbi5iw7jlh3s1vw9218b36-python3.6-pyls-mypy-0.1.3
/nix/store/943hn4qjvk8pf1yriagif3hlxicxkx0v-python3.6-pyls-isort-0.1.1
```
