From: "tzemanovic" <tzemanovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zip-archive update causing a runtime error in elm
Date: Sun, 20 Jan 2019 19:38:35 +0000
Message-ID: <54384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54384
X-GitHub-Login: tzemanovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

An update of zip-archive package from 0.3.3 to 0.4 in https://github.com/NixOS/nixpkgs/commit/91ec96d77d146efa7595b6d3f12193a89958ec0a is causing a runtime error in elm compiler (https://github.com/elm/compiler/issues/1882). It would be good to set the elm's dependency on zip-archive to version < 0.4 until this gets fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54384
