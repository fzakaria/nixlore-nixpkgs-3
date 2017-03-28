From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3Packages.pyudev is broken (no module named pytest)
Date: Tue, 28 Mar 2017 19:48:24 +0000
Message-ID: <24415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24415
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pyudev does not install as pytest seems to be missing when executing the tests.

output [here](https://gist.github.com/xwvvvvwx/3e9aba798b8bd5463b4c3fb5d4f05a6b)

### Steps to reproduce

1. `nix-shell -p python3Packages.pyudev`

## Technical details

* System: NixOS: `17.09pre102667.2839b10 (Hummingbird)`
* Nix version: `1.11.7`
* Nixpkgs version: `17.09pre104410.65593e6`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24415
