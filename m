From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blivet: Merge nixpart -> blivet and pythonModules.blivet
Date: Fri, 31 Jan 2020 02:16:10 +0000
Message-ID: <78936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78936
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there is https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/nixpart/0.4/blivet.nix which is specific to nixpart and https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/blivet/default.nix which is ancient

The nixpart blivet package additionally includes an optional udev patch which is no longer in use due to https://github.com/NixOS/nixops/issues/1213 and should be removed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78936
