From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pylint-django: 2.0.12 -> 2.0.13
Date: Sun, 09 Feb 2020 16:05:08 +0000
Message-ID: <79627.c583862034@nixpkgs.nixlore.dev>
In-Reply-To: <79627@nixpkgs.nixlore.dev>
References: <79627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79627#issuecomment-583862034
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kamado/.cache/nixpkgs-review/pr-79627/build.nix
builder for '/nix/store/63yzb1a7c71ps3fnc32hqahs80h5zd1h-prospector-1.2.0.drv' failed with exit code 1; last 10 log lines:
  Processing ./prospector-1.2.0-py3-none-any.whl
  Requirement already satisfied: pep8-naming<=0.4.1,>=0.3.3 in /nix/store/yq946dhwdg77xxja5gly098pi8k2vbn2-python3.7-pep8-naming-0.4.1/lib/python3.7/site-packages (from prospector==1.2.0) (0.4.1)
  Requirement already satisfied: astroid==2.3.3 in /nix/store/44vpikhixlxdd3kkla6vgi8b492d241q-python3.7-astroid-2.3.3/lib/python3.7/site-packages (from prospector==1.2.0) (2.3.3)
  Requirement already satisfied: pylint==2.4.4 in /nix/store/chgjsy38k0jni21sc9yq4gwr21pc9iqg-python3.7-pylint-2.4.4/lib/python3.7/site-packages (from prospector==1.2.0) (2.4.4)
  Requirement already satisfied: pyflakes<2.2.0,>=0.8.1 in /nix/store/v1cai8ydncigx2a0sj0khjsn2ch02kjb-python3.7-pyflakes-2.1.1/lib/python3.7/site-packages (from prospector==1.2.0) (2.1.1)
  Requirement already satisfied: pylint-flask==0.6 in /nix/store/ll8wc6mx4fraw9swgxrc6mpgfhda8045-python3.7-pylint-flask-0.6/lib/python3.7/site-packages (from prospector==1.2.0) (0.6)
  Requirement already satisfied: pycodestyle<=2.5.0,>=2.0.0 in /nix/store/30zx7qbvj4jwgsc7r7pk0vm6053045dv-python3.7-pycodestyle-2.5.0/lib/python3.7/site-packages (from prospector==1.2.0) (2.5.0)
  Requirement already satisfied: pydocstyle>=2.0.0 in /nix/store/avp30f8iai14y030xpbnlc8x5imd4dwd-python3.7-pydocstyle-4.0.1/lib/python3.7/site-packages (from prospector==1.2.0) (4.0.1)
  ERROR: Could not find a version that satisfies the requirement pylint-django==2.0.12 (from prospector==1.2.0) (from versions: none)
  ERROR: No matching distribution found for pylint-django==2.0.12 (from prospector==1.2.0)
cannot build derivation '/nix/store/9b23rycpdhc260sphdzq0h0ycn45kwlk-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 136 copied (457.6 MiB), 93.9 MiB DL]
error: build of '/nix/store/9b23rycpdhc260sphdzq0h0ycn45kwlk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79627
1 package failed to build:
prospector

2 package built:
python37Packages.pylint-django python38Packages.pylint-django
```
