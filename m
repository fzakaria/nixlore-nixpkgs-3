From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Fix GHCJS for cabal-install-1.22.8.0
Date: Thu, 18 Feb 2016 08:28:27 +0000
Message-ID: <13093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13093
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This splits off the stage2 packages from `ghcjs`. As a result, this _should_ fix the build (currently rebuilding this on the latest master).

/cc @Ericson2314 @pikajude @ryantrinkle

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13093
base-commit: b3f764428f87ad2b4b3fb32de350a404272ce40e
