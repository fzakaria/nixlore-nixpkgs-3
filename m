From: "traustitj" <traustitj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing compiler paths
Date: Tue, 09 May 2017 07:02:12 +0000
Message-ID: <25637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25637
X-GitHub-Login: traustitj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When installing python modules inside a virtualenv, building fails

### Steps to reproduce
nix-env -i libffi (requirement)
virtualenv env
source env/bin/activate
pip install bcrypt

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
(unfortunately I am not near the box in question, I installed Nixos a week ago with the latest image). I can supply this information later if absolutely needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25637
