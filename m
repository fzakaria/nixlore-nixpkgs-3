From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create UDEV rules for Steam Controller
Date: Tue, 25 Sep 2018 11:29:31 +0000
Message-ID: <47314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47314
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Steam Controller to work correctly, you need to add several udev rules. Those rules are included in the archive fetched to create the steam package : https://github.com/NixOS/nixpkgs/blob/a729229d19445750a313e82a74f79845041786b4/pkgs/games/steam/steam.nix#L11

Would it be possible to create an udev package with those rules ? I can't think of the best way to achieve this.

Help would be much appreciated :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47314
