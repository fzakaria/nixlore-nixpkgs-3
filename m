From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Enable two modern features of GNU global
Date: Tue, 31 Mar 2015 13:37:53 +0000
Message-ID: <7107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7107
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables:
- Use of SQLite as the storage backend (available since 6.3.3)
- Optional use of the ctags backend (which, by way of pygments, allows indexing many more languages than what GNU global normally provides).  Using ctags requires setting up a configuration file, so this should not affect users who only care about GNU global's normally supported languages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7107
base-commit: 146eb665d0fd660260992b7730ddab9af5801239
