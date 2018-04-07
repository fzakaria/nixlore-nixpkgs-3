From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 06:40:40 +0000
Message-ID: <38483.c379436798@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379436798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=932c3e03-9283-4ea8-9167-2ec18b3bc155)

Attempted: beancount, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```
wrapping `/nix/store/fm84mxgxlbhjpkq5sxqmlnlqv9w9yvdp-mkdocs-0.17.3/bin/mkdocs'...
running install tests
...................................................................................................................................................................................................................................
----------------------------------------------------------------------
Ran 227 tests in 0.832s

OK
building of '/nix/store/xl7sf65zyyrwmn55jsamxkvi6f35mmfk-python2.7-pyserial-3.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/fr5n0mq6wwxpjz0nydxjmapdinrv7arj-OctoPrint-1.3.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fr5n0mq6wwxpjz0nydxjmapdinrv7arj-OctoPrint-1.3.6.drv' failed
```
