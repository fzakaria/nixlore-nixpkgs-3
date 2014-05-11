From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add oraclejdk8
Date: Sun, 11 May 2014 10:18:31 +0000
Message-ID: <2610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2610
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds Oracle JDK 8. This also includes a workaround for `relocation error` that is result from `patchelf` and `strip`. See https://github.com/NixOS/patchelf/issues/10 for details.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2610
base-commit: 74cd7cb3c8233436d79554f4ddb7dbbe554fa36c
