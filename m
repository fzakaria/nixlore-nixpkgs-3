From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: switch to wheel format
Date: Thu, 21 Feb 2013 16:08:41 +0000
Message-ID: <329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been accepted as _the_ binary format for Python.

See:
- https://pypi.python.org/pypi/wheel/0.15.0
- http://www.python.org/dev/peps/pep-0427/

Basically we switch from _bdist_egg_ to _bdist_wheel_.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329
