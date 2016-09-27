From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php-fpm module: cleanup
Date: Tue, 27 Sep 2016 01:30:42 +0000
Message-ID: <18993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18993
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Improve PHP-FPM module documentation.

Side note: Do we really need two options for pool declaration? It seems to that it can bring more trouble than benefits.
I am personally in favor of `pool` as having `listen` in a dedicated attribute can be useful for declaring webservices.
###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- Added example for the pool option
- Unified PHP-FPM spelling

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18993
base-commit: 98a9d815e05dd56aba0f9040d96092335cd90444
