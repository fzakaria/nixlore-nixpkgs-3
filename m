From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Fix fetchzip
Date: Fri, 23 Jan 2015 05:37:17 +0000
Message-ID: <5910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5910
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes:
- Passing stripRoot.
- Archives containing a single file.
- Archives where the root folder has the same name as one of it's children.

Fixes #5851

@edolstra would you mind reviewing this for me, please? I've tested this thoroughly, but wanted to get your feedback first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5910
base-commit: fc01353703426458d6990239936659ed3130d294
