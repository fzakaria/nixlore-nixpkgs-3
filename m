From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 02:43:20 +0000
Message-ID: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ~~nix-prefetch-hg:~~
  - ~~disable SSL cert checking via --insecure flag~~
- ~~nix-prefetch-git:~~
  - ~~disable SSL cert checking via GIT_SSL_NO_VERIFY=true~~
  - ~~print hash in base32 by default~~

---

**EDIT:**

Per the comments below, we should really do the opposite of what I propose above.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4107
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
