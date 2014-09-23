From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmplayer fails to build on Hydra
Date: Tue, 23 Sep 2014 06:35:45 +0000
Message-ID: <4220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4220
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmplayer fails to build on Hydra because it apparently tries to run waf (http://code.google.com/p/waf/) first. Locally however even though it complains, the `nix-build` proceeds. This is to discuss this problem. instead of discussing this at #4175

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4220
