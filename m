From: "monocell" <monocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix crackxls libgsf dependency and naming problem
Date: Tue, 02 Jun 2015 12:30:05 +0000
Message-ID: <8128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8128
X-GitHub-Login: monocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without pkgconfig crackxls wouldn't find libgsf which is optional but useful.
Also the v in the name prevents nix from recognizing the version part.
Sorry for the sloppiness.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8128
base-commit: ba809cf9a3aa2aefe9721e003c07d53767f2032b
