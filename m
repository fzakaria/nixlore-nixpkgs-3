From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing: systemd service files are not installed
Date: Mon, 07 Jan 2019 03:41:58 +0000
Message-ID: <53538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53538
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
$out/lib/* paths are not being installed when the service is enabled or the package is added to the environment.


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53538
