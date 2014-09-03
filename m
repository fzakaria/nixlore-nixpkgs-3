From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vacuum-graphviz does not expose necessary runtime deps
Date: Wed, 03 Sep 2014 21:55:08 +0000
Message-ID: <3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3957
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. depend on `haskellPackages.vacuumGraphviz`
2. try to use the `vacuumToPng` function. You'll be promptly informed that you don't have `dot` which comes from `pkgs.graphviz`, notably not from `haskellPackages.graphviz`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3957
