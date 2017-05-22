From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python says it cannot find SetupTools
Date: Mon, 22 May 2017 08:03:02 +0000
Message-ID: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed Python3, python 3 setuptools, and pip.

Whenever I run a pip install or python ./setup I get a complaint that it cannot find module setuptools.

When I pip install setuptools it says its already installed and points to the nix path ( which is probably created by installing setuptools via python35Packages.setuptools.

But my error remains.  What is wrong with the default python setup to where it cannot find the modules to import that are being installed by the nix expression?

When I check for 'echo $PYTHONPATH' nothing is returned.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25984
