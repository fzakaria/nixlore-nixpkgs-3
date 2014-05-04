From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add an expression for the "Mac-Port" variant of Emacs on darwin
Date: Sun, 04 May 2014 07:10:27 +0000
Message-ID: <2491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2491
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a Carbon Emacs backport, which has several advantages over the stock Cocoa Emacs, mostly in terms of font rendering and subprocess communication speed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2491
base-commit: 70b39119c34fe73f4c0e46dfc8eeed8570ec847d
