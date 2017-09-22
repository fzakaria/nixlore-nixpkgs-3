From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OracleJDK8distro defaults to 141 instead of 144 / Packaging of OracleJDK9distro
Date: Fri, 22 Sep 2017 22:08:11 +0000
Message-ID: <29675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29675
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS builds are breaking due to the OracleJDK8 version being set to 141 rather than the current 144 I've downloaded and added to my Nix store. I see the package version in this repo is currently marked 144, so suspect this could be because I'm still on Nix 1.11.9 (my general issues upgrading are documented in a much more involved issue here: https://github.com/NixOS/nixpkgs/issues/29290).

Additionally, I can't find an issue about packaging OracleJDK9. If no one more experienced is available to handle this, I'd be happy to submit a PR myself (although can't promise I'll get it right the first time :woman_shrugging:).

* System: NixOS 17.03
* Nix version: 1.11.9
* Nixpkgs version: 17.03.1853.b7e4857dd9
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29675
