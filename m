From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.callCabal2nix: provide fallback name
Date: Sat, 04 Feb 2017 07:03:30 +0000
Message-ID: <22427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22427
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I realized just after my last patch that `callCabal2nix` did not accept paths (e.g. `callCabal2nix ./. {}` is an error). This is too limiting. Sorry I didn't catch it earlier.

Do you have any other recommendations while I'm revisiting this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22427
base-commit: e4fe2165a06cde38280cb7cf2c41ba92eea531de
