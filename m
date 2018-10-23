From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hmatrix-quadprog depends on unpackaged system library
Date: Tue, 23 Oct 2018 16:07:55 +0000
Message-ID: <48895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48895
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
hmatrix-quadprog depends on https://github.com/liuq/QuadProgpp which is currently not packaged in nixpkgs


### Steps to reproduce
Try to build `haskellPackages.hmatrix-quadprog`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48895
