From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper around clang doesn't build with gcc 4.9
Date: Fri, 13 Mar 2015 15:51:39 +0000
Message-ID: <6787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6787
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build clang 3.6 in staging with `stdenv = overrideCC stdenv gcc49;`, pkgs/build-support/cc-wrapper/default.nix:174 fails to evaluate because `cc` does not have the attribute `gcc`.

cc @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6787
