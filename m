From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using postgis & postgresql inside a nix-shell
Date: Tue, 03 Apr 2018 07:20:46 +0000
Message-ID: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's `pkgs.postgis` but it's designed to be used by NixOS services. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.nix

Is there a way to get postgresql and postgis working within a nix-shell? I'm guessing this requires manual setup of the postgresql database files (which may involve manual installation of postgis then).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38369
