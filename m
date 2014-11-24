From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add faust, the functional audio stream programming language
Date: Mon, 24 Nov 2014 05:04:39 +0000
Message-ID: <5104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5104
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has just the bare Faust compiler, which will compile a faust.dsp file to a c++ file.
A full Faust development environment includes a group of scripts that compile that c++ file to a binary.
As there are around 30 of these, with lot's of dependencies, which are all optional, it was decided on IRC that these would be made into a separate package. Work has been done on that as well.

PS: this is my first pull-request ever, plus I'm new to NixOS. My apologies for any errors in form or content.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5104
base-commit: c07f81ce894bbaa05ab42a0d92a4ffdd924ce35a
