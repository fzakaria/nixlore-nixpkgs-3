From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x42-plugins: do not know how to unpack source archive
Date: Tue, 06 Dec 2016 18:54:20 +0000
Message-ID: <20950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20950
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package [x42-plugins](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/audio/x42-plugins/default.nix) alternates between building fine and ["do not know how to unpack source archive"](https://hydra.nixos.org/build/44408606/log).
It has been doing this for months, even for different versions of the pkg.
It has the same storepath for the .tar.xz, for both the good and bad builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20950
