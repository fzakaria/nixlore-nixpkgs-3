From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod not currently compatible with Cabal 1.22
Date: Sat, 21 Feb 2015 12:00:58 +0000
Message-ID: <6496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6496
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kazu-yamamoto/ghc-mod/issues/417

Currently in haskellng cabal-install is v1.22 , this means if a project folder has the files created by cabal configure, ghc-mod will not work due to a bug. Perhaps the default version of cabal-install should be 1.20  until this is fixed ? I didn't find a way to specify a previous version of cabal-install in the shell.nix using the new haskellng syntax without camel case.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6496
