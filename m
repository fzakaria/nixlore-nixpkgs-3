From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell generic builder: Use ghcjs's hsc2hs.
Date: Thu, 06 Apr 2017 01:10:44 +0000
Message-ID: <24663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24663
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required when using ghcjs to compile Setup.hs, which we do since #23614.

See comments on https://github.com/ghcjs/ghcjs/commit/c35350a212f20bd4cb7486bf49044f7a1329fc93

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24663
base-commit: d95fb5f2ac340b8d5dda8bc36de32c88dbcc6ee3
