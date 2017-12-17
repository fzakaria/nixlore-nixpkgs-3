From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bootstrap-tools needs to be updated
Date: Sun, 17 Dec 2017 23:55:51 +0000
Message-ID: <32782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32782
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In particular the `bash` in http://tarballs.nixos.org/stdenv-linux/x86_64/4907fc9e8d0d82b28b3c56e3a478a2882f1d700f/bootstrap-tools.tar.xz is too old for `make-wrapper`. This has already been worked around in `pkgs/applications/networking/cluster/mesos/default.nix`. This work-around should likely be removed once `bootstrap-tools` has been updated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32782
