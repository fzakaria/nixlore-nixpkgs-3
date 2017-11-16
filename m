From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] breakpad: delete
Date: Thu, 16 Nov 2017 17:23:38 +0000
Message-ID: <31746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31746
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This library does not compile with the current glibc (#31696) and is unused since 74f7db075a89c92cf65c68a6e2bc64fd01d7da7f.

###### Things done

nox-review: nothing changed

/cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31746
base-commit: 15ba4a5cfd13966a54e0b66dafd2f39f3e95ba34
