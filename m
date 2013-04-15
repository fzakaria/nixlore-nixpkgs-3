From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Mon, 15 Apr 2013 21:21:45 +0000
Message-ID: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this commit ghc-wrappers will add ghc's documentation to
./nix-profile. ${ghc.version} is appended to the default documenation
folder so multiple ghc versions will not clobber each other.

Added support for preInstall and postInstall hooks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466
base-commit: e60cb1713f85b8fba7034a04ee25c1fc95ce7636
