From: "tftio" <tftio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] transmission: parameterize user/group and directories
Date: Wed, 10 Aug 2016 18:39:59 +0000
Message-ID: <17644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17644
X-GitHub-Login: tftio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is less straightforward; the user/group part was easy, but I
got a bee in my bonnet about moving stuff out of the untyped
'.settings' and up into the config itself. It could likely stand some
expert Nixery, as I couldn't figure out how to force evaluation of the
settings in such a way that I could set only baseDir and have the rest
of the tree built relative to that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17644
base-commit: 26d25774fae5b60c0c5ddbf37bae163c9569e4ff
