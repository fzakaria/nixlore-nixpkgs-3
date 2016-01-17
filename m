From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lean: update and add wrapper for linja
Date: Sun, 17 Jan 2016 18:35:17 +0000
Message-ID: <12443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12443
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, the `linja` tool fails if the dependency `ninja` is not present in `PATH`.  In this case, `linja` unsuccessfully tries to download a copy of ninja into the nix store directory.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12443
base-commit: ae5ef2b00955a8b8cbcc93a6682a8275c4d5e52c
