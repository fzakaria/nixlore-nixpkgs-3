From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: add missing libs and clean up
Date: Thu, 22 Jan 2015 22:26:38 +0000
Message-ID: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cleans up the Racket expression and adds the following missing libs which are dependencies for some included Racket libraries:
- `gmp`
- `mpfr`
- `poppler`

Also uses Nixpkgs' `libffi` (in keeping with upstream defaults), instead of using the one that is included with the Racket src as a fallback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5907
base-commit: 8b79a73905874620cbdd78110f217dcfc887952e
