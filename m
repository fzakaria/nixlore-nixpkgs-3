From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocaml_4_02 : Fix src
Date: Fri, 23 Sep 2016 20:02:34 +0000
Message-ID: <18893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18893
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 08b85f5f9917cad708faab7fc81b1c155d478328 introduced a wrong src url for ocaml 4.02 (and thus
  broke a lot of stuff),
  This restores the correct url.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18893
base-commit: 0a2f4e4d56d8ddd46ad4743ef614b63da0b28836
