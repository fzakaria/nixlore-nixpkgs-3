From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs-lint: add check for meta.platforms attribute
Date: Mon, 02 Sep 2013 20:17:16 +0000
Message-ID: <904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/904
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All nix packages should have a meta.platforms attribute, right? With this patch it's easy to find the packages that do not have it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/904
base-commit: bb440b3612bd228e8bc8f2a32b4d840a7e714be2
