From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Work around issues that appear when compiling the 'split' and 'dependent-map' packages with ghcjs
Date: Fri, 02 Jan 2015 19:34:19 +0000
Message-ID: <5534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5534
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages work in ghc but not in ghcjs; I've reported the issue to the ghcjs team, and these workarounds can be removed when nixpkgs updates ghcjs to a version that fixes them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5534
base-commit: ab18f1509ac150e2fa649f7e198923d46c89a23b
