From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] NixOS docs: making it easier to hack on
Date: Sat, 28 Apr 2018 11:33:19 +0000
Message-ID: <39649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39649
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Make the docs easier to hack on with normal editors

Commits:

1. make a single build provide all the automatically generated XML you need to build with normal tools
2. create a makefile for debugging with xmloscopy, and made options-db.xml validate (this required adding a parent element, and then updating the including places to ignore the parent element.)
3. some of the same
4. note about `make` in the nixos docs

I:

 - built the docs, they look good
 - built the man pages, they look good
 - wrote and tested this without much sleep
 - would like this to be backported

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39649
base-commit: df8d21623f56e4040d664608cd60ef464a20ae59
