From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haddock 2.14.x specifies unused buildTools
Date: Sat, 03 May 2014 09:57:15 +0000
Message-ID: <2481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2481
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`development/tools/docummentation/haddock/2.14.*.nix` specifies

`buildTools = [ alex happy ];`

With 2.14.x release of Haddock, we no longer use either one of these so there's no need to pull these in.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2481
