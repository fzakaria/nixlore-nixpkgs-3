From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steam: replace steamdeps
Date: Thu, 05 Feb 2015 15:22:43 +0000
Message-ID: <6176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6176
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes original `steamdeps` from Valve which tries to install its dependencies using `apt-get`. It also adds an option to use debug version of `steamdeps` which would dump all dependencies it was asked for into a file.

@jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6176
base-commit: 5b52dd91e6354b240b47e3c1734ce2aae89d8243
