From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Tue, 28 May 2019 01:42:39 +0000
Message-ID: <55149.c496334921@nixpkgs.nixlore.dev>
In-Reply-To: <55149@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#issuecomment-496334921
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be fine, at least the language server part, since tooltips are showing up. Though maybe because of my settings, I'm getting an error with `isort` which I'll get around to fixing someday.
```
Error: Traceback (most recent call last):
  File "/nix/store/a1qpngl6wcrhi6i8pc0ic9l3pnwc4bmd-vscode-insiders-extension-ms-python-python-2019.4.12954/share/vscode-insiders/extensions/ms-python.python/pythonFiles/sortImports.py", line 11, in <module>
    import isort.main
  File "/nix/store/a1qpngl6wcrhi6i8pc0ic9l3pnwc4bmd-vscode-insiders-extension-ms-python-python-2019.4.12954/share/vscode-insiders/extensions/ms-python.python/pythonFiles/lib/python/isort/main.py", line 29, in <module>
    import setuptools
ModuleNotFoundError: No module named 'setuptools'
```
