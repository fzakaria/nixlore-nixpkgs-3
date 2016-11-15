From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardware.sane.enable conflicts with opengl
Date: Tue, 15 Nov 2016 02:18:22 +0000
Message-ID: <20420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20420
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated to the latest nixos-unstable. nixos-rebuild gives

error: The unique option `environment.sessionVariables.LD_LIBRARY_PATH' is defined multiple times, in `/etc/nixos/nixpkgs/nixos/modules/services/hardware/sane.nix' and `/etc/nixos/nixpkgs/nixos/modules/hardware/opengl.nix'.

setting `hardware.sane.enable = false` gets rid of the error, but that's obviously not ideal

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20420
