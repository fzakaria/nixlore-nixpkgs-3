From: "ixxie" <ixxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS rebuild switch often results on a black screen
Date: Fri, 01 Sep 2017 12:02:59 +0000
Message-ID: <28820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28820
X-GitHub-Login: ixxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some months now, maybe one out of three or four times I try to rebuild my system with `nixos-rebuild switch`, the build succeeds but results in a black screen. This means I have to force a hard reboot, after which the system works fine and the new generation is there.

In case it helps, here are my [configuration files](https://github.com/ixxie/fluxstack).

* System: NixOS 17.03.1517.849b5a5193 (Gorilla)
* Nix version: 1.11.11
* Nixpkgs version: "17.03.1775.56da88a298"
* Sandboxing enabled: nope

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28820
