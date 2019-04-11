From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Displaylink broken on 19.03
Date: Thu, 11 Apr 2019 14:52:29 +0000
Message-ID: <59312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59312
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Boots up and shows the screen, but it has flickr rows all the way down and 100% unuseable.


### Steps to reproduce
Nixos channel 19.03, build, boot, try to use screen using the Displaylink Dock USB 3.0 DVI.


## Technical details
Using a Lenovo x230 in a docking station, which connects to the USB 3.0 dock `Lenovo ThinkPad Mini Dock Plus Series 3`

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59312
