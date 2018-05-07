From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update GHCJS to version based on GHC 8.4
Date: Mon, 07 May 2018 19:36:21 +0000
Message-ID: <40140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40140
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GHCJS has recently been updated to support GHC 8.4. This should be packaged along with the other versions and probably made the default eventually.

https://github.com/ghcjs/ghcjs/issues/602

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40140
