From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update colorama and related
Date: Sat, 03 Jun 2017 11:16:49 +0000
Message-ID: <26311.c305968619@nixpkgs.nixlore.dev>
In-Reply-To: <26311@nixpkgs.nixlore.dev>
References: <26311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26311#issuecomment-305968619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I starting `tmuxp`, I get the following error message:
```
Traceback (most recent call last):
  File "/nix/store/zphh0zdij5mjv1hccmd2lp7x746lkl5n-tmuxp-1.3.1/bin/.tmuxp-wrapped", line 8, in <module>
    from tmuxp import cli
  File "/nix/store/zphh0zdij5mjv1hccmd2lp7x746lkl5n-tmuxp-1.3.1/lib/python2.7/site-packages/tmuxp/__init__.py", line 20, in <module>
    from . import config, util, cli
  File "/nix/store/zphh0zdij5mjv1hccmd2lp7x746lkl5n-tmuxp-1.3.1/lib/python2.7/site-packages/tmuxp/cli.py", line 17, in <module>
    from libtmux.common import has_minimum_version, which
ImportError: cannot import name has_minimum_version
```
