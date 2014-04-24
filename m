From: "Chaddai" <Chaddai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] TeXmaker
Date: Thu, 24 Apr 2014 09:07:35 +0000
Message-ID: <2368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2368
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
TeXMaker is an advanced LaTeX editor, used by many math teachers and some scientists to edit their LaTeX documents. With it and TeXstudio, LaTeX users will have two very good multiplatforms options to edit LaTeX in addition to emacs, vim or less specialized editors.

poppler-qt4 didn't benefits from a pkgconfig file due to the way poppler/default.nix is agenced, this is now corrected which should simplify future packages that use poppler-qt4.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2368
base-commit: 1a877418d4f02967c14394db9f83139892ec0465
