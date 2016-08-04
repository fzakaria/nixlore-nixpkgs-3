From: "bradediger" <bradediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elm: Constrain aeson-pretty to <0.8
Date: Thu, 04 Aug 2016 15:32:28 +0000
Message-ID: <17511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17511
X-GitHub-Login: bradediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes compilation error in elm 0.17.1 by locking `aeson-pretty` to <0.8. This is [fixed upstream](https://github.com/elm-lang/elm-compiler/commit/eae9303fbed6ec929478315035fbe2e354e865e5) but they have not issued a new release yet.

Fixes #17424.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17511
base-commit: 037d9c6cab17a5dc28ed01c6b96c74e55cee57bc
