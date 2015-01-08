From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix elm-reactor.
Date: Thu, 08 Jan 2015 14:14:33 +0000
Message-ID: <5641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5641
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The elm-reactor setup.hs file tries to build an elm file that's not
distributed in the cabal archive. The archive contains the
already-compiled js file so the step is unnecessary and I'm patching
it out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5641
base-commit: 9a5da8168d0bb1cf64fb56f74a173cd135eaa9d6
