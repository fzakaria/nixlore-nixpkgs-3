From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.carbon: 1.1.4 -> 1.1.5
Date: Wed, 02 Jan 2019 23:41:15 +0000
Message-ID: <53248.c451019445@nixpkgs.nixlore.dev>
In-Reply-To: <53248@nixpkgs.nixlore.dev>
References: <53248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53248#issuecomment-451019445
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has python3 support and executing anything in `$out/bin` results in
```
Traceback (most recent call last):
  File "/nix/store/xx7h44c8agl23s80wg6wblbg6k4nph9h-python2.7-carbon-1.1.5/bin/.carbon-cache.py-wrapped", line 29, in <module>
    from carbon.util import run_twistd_plugin  # noqa
ImportError: No module named carbon.util
```
