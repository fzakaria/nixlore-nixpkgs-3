From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `azure-xplat-cli` should be removed in favor of azure-cli (the python package)
Date: Sat, 28 Apr 2018 05:54:27 +0000
Message-ID: <39638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39638
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`azure-cli` is the 2.0 of Azure's CLI. 

There is a significant amount of functionality only available through it, and it's generally just always preferrable. We should package it. I hope to be able to do this, but any pointed appreciated.

(It's generally installable with `pip install --user azure-cli` but it has FFI and C dependencies in some places.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39638
