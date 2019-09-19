From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 13:35:42 +0000
Message-ID: <69088.c533133624@nixpkgs.nixlore.dev>
In-Reply-To: <69088@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#issuecomment-533133624
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/7hp7vaai1lxmrfmf0hrz078sjnzqgk72-webmacs-0.8/bin/.webmacs-wrapped", line 7, in <module>
    from webmacs.main import main
  File "/nix/store/7hp7vaai1lxmrfmf0hrz078sjnzqgk72-webmacs-0.8/lib/python3.7/site-packages/webmacs/main.py", line 27, in <module>
    from .ipc import IpcServer
  File "/nix/store/7hp7vaai1lxmrfmf0hrz078sjnzqgk72-webmacs-0.8/lib/python3.7/site-packages/webmacs/ipc.py", line 23, in <module>
    from . import version
  File "/nix/store/7hp7vaai1lxmrfmf0hrz078sjnzqgk72-webmacs-0.8/lib/python3.7/site-packages/webmacs/version.py", line 25, in <module>
    from PyQt5.QtWebEngineWidgets import QWebEngineProfile
ModuleNotFoundError: No module named 'PyQt5.QtWebEngineWidgets'
```
any ideas?
