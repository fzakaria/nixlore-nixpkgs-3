From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Improve hdf5 options
Date: Mon, 19 Oct 2015 13:18:12 +0000
Message-ID: <10477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10477
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While adding options to the function, I also provided some default derivations in `pkgs/top-level/all-packages.nix` (`hdf5-cpp` and `hdf5-fortran`).

I am not sure if this is the best way to proceed. Those options are mainly used to build libraries, and can easily be overridden by any derivation that needs the library. Only a subset of the possible derivations is described in `all-packages.nix`. On the other hand, having the  derivations available here is kind of way to let user know that those options exists for the library…

What would be the “canonical” approach to write this derivation?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10477
base-commit: 947fdd6b7e7f9281bad024331f242e26bdc68916
