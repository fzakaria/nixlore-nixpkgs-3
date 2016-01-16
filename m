From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] racket: 6.2.1 -> 6.3, add parameter to enable building docs
Date: Sat, 16 Jan 2016 21:09:53 +0000
Message-ID: <12431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12431
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- 6fc61a1 adds a `disableDocs` parameter to the Racket expression, with a default argument of `true`.  This default remains consistent with changes introduced in 89cec0c, which disabled building Racket's documentation to reduce Hydra build failures.  The new parameter allows users to locally build Racket w/documentation by means of `packageOverrides`.  It was named to maintain consistency with upstream configuration options. 
- 00f394e updates Racket to version 6.3.

Both changes have been tested locally against `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12431
base-commit: 75284b09e16f3168abc5273a9ed28d1fb4b33adf
