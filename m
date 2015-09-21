From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] metis: init at 2.3
Date: Mon, 21 Sep 2015 07:45:38 +0000
Message-ID: <9976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9976
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this metis theorem prover has the same name as the metis graph partioning library (packaged in `pkgs/development/libraries/science/math/metis`).  So I've used the `metisProver` attribute name here instead of just `metis`.

Should I also change the package name so that `nix-env` doesn't get confused?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9976
base-commit: 3e9e2d99fa21600d57d927a48e15dc3b76f6b11d
