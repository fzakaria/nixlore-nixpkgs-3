From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yle-dl: add setuptools dependency
Date: Fri, 17 Jan 2020 18:42:56 +0000
Message-ID: <77811.c575746850@nixpkgs.nixlore.dev>
In-Reply-To: <77811@nixpkgs.nixlore.dev>
References: <77811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77811#issuecomment-575746850
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the actual trace:
```
Traceback (most recent call last):
  File "/nix/store/48r2sjg5mv216aayb4mcs57gxrm96fdp-yle-dl-2.31/bin/.yle-dl-wrapped", line 6, in <module>
    from yledl.yledl import main
  File "/nix/store/48r2sjg5mv216aayb4mcs57gxrm96fdp-yle-dl-2.31/lib/python2.7/site-packages/yledl/__init__.py", line 2, in <module>
    from .yledl import download, StreamAction
  File "/nix/store/48r2sjg5mv216aayb4mcs57gxrm96fdp-yle-dl-2.31/lib/python2.7/site-packages/yledl/yledl.py", line 36, in <module>
    from .downloaders import downloader_factory, StreamFilters, IOContext, \
  File "/nix/store/48r2sjg5mv216aayb4mcs57gxrm96fdp-yle-dl-2.31/lib/python2.7/site-packages/yledl/downloaders.py", line 28, in <module>
    from pkg_resources import resource_filename
ImportError: No module named pkg_resources
```
