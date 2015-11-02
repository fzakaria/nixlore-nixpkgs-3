From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: qt4: add required inputs
Date: Mon, 02 Nov 2015 07:42:27 +0000
Message-ID: <10788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10788
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat fixes qt4 build on the new darwin stdenv with sandbox. At least it gets built.

There must be something wrong with configure, because I have to add libcxx to make build find all the headers. Also, this don't yet produce working GUI Apps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10788
base-commit: 4435e317e9afab2b2f9b7531df2ffed61fe3fb8a
