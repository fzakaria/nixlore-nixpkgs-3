From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: generic builder must replace edited cabal files before the patch phase
Date: Fri, 23 Jan 2015 20:53:20 +0000
Message-ID: <5922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, we cannot use the patch phase to patch the Cabal file!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5922
