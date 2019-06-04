From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purescript: add test that compiles & runs a minimal module
Date: Tue, 04 Jun 2019 10:58:04 +0000
Message-ID: <62656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62656
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the compiler actually works.

`console.log` is wrapped in a purescript function and everything is
run with nodejs.

@GrahamcOfBorg run purescript.tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62656
base-commit: 36de7f41814755fe26c6459bcb2a6c0a33fe6cc4
