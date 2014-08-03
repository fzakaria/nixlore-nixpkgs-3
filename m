From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape cannot open dxf files (missing python-lxml)
Date: Sun, 03 Aug 2014 19:37:24 +0000
Message-ID: <3449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3449
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ inkscape foo.dxf`
results in

`The fantastic lxml wrapper for libxml2 is required by inkex.py and therefore this extension. Please download and install the latest version from http://cheeseshop.python.org/pypi/lxml/, or install it through your package manager by a command like: sudo apt-get install python-lxml`

expected result: 
No such message is displayed and the foo.dxf file is correctly loaded. 

Inkscape 0.48.5 r10040 (Aug  3 2014) compiled from git version (nixpkgs) 5fc4ab1dfe9bb6fa7cc7d4728fe14aaa06431fc3

A similar thing happens for the package in unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3449
