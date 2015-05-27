From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openjpeg: refactor, fixes #8017
Date: Wed, 27 May 2015 15:57:18 +0000
Message-ID: <8019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8019
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Disable JPIP which requires Java
- fix typo in nativeBuildInputs, which fixes pkgconfig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8019
base-commit: 069913e1b90f649e66f7542ba7c1437a6a2d7f0f
