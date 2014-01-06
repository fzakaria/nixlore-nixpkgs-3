From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python- prefix for python applications?
Date: Mon, 06 Jan 2014 19:49:39 +0000
Message-ID: <1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1466
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

offlineimap lives in tools/networking/offlineimap and _does not_ use the "python-" name prefix.

afew lives in top-level/python-packages.nix and _does_ use the "python-" name prefix.

I consider both to be applications that I install to use one or more scripts it ships with in contrast to python modules that I install to use in my own python applications.

In other words, I don't care so much whether it is written in python and which version of python it uses and would argument that python applications should be all available as top-level derivations and not use a name prefix, like offlineimap already does.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1466
