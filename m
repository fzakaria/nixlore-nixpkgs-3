From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 18:43:55 +0000
Message-ID: <38483.c379342000@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379342000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=63771453-0dc2-4231-a156-42d325680ae9)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

Partial log (click to expand)
```
/build/source/src/octoprint/server/__init__.py:13: ExtDeprecationWarning: Importing flask.ext.babel is deprecated, use flask_babel instead.
  from flask.ext.babel import Babel, gettext, ngettext
/build/source/src/octoprint/server/__init__.py:14: ExtDeprecationWarning: Importing flask.ext.assets is deprecated, use flask_assets instead.
  from flask.ext.assets import Environment, Bundle
...............................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................SSSSSS....................................................................................
----------------------------------------------------------------------
Ran 633 tests in 77.223s

OK (SKIP=6)
[31;1merror:[0m build of '/nix/store/7bq6jngcvwhj4v61x7nks3s3j035khji-bonfire-unstable-2017-01-19.drv' failed
```
