From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python: nbconvert update and new tabulate package
Date: Fri, 30 Oct 2015 13:49:08 +0000
Message-ID: <10718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tabulate tests disabled since test can't import relative module inside tests folder.
Module works fine though
(they should add `import sys; sys.path.append('..')` or something)

@domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10718
base-commit: dd3d3110a7ff89ad839db31fbb6a8c0459acee6b
