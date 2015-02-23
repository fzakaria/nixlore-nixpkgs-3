From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: For HaskellNG, packageConfDir uses $TMP not $TMPDIR
Date: Mon, 23 Feb 2015 01:29:20 +0000
Message-ID: <6525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6525
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this by design? See https://github.com/NixOS/nixpkgs/blob/5d5b51dfc0400bc237e4415a36e6f6d8acbf723b/pkgs/development/haskell-modules/generic-builder.nix#L132

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6525
