From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Travis CI build currently broken
Date: Wed, 13 Jan 2016 06:25:06 +0000
Message-ID: <12350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12350
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `phantomjs2` commit e6a892bb55e664a7ac151855fefb579812c66e60 broke the build.

Error log:

``````
=== Verifying that nixpkgs evaluates...
error: value is a set while a list was expected, at /home/travis/build/NixOS/nixpkgs/pkgs/development/tools/phantomjs2/default.nix:115:44
(use ‘--show-trace’ to show detailed location information)

The command "./maintainers/scripts/travis-nox-review-pr.sh nix" failed and exited with 1 during .

Your build has been stopped.```
``````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12350
