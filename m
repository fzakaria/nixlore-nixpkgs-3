From: "cgonyeo" <cgonyeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] acbuild: 0.1.1 -> 0.2.2 and moved to own default.nix
Date: Tue, 22 Dec 2015 23:35:11 +0000
Message-ID: <11889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11889
X-GitHub-Login: cgonyeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved acbuild into its own directory and default.nix, bumped the version to 0.2.2, and listed myself as the maintainer (I did write it after all).

Wasn't certain what directory would be best to put acbuild under. It's currently under `pkgs/applications/misc`, but perhaps something more specific like `pkgs/applications/virtualization` would make more sense.

cc @garbas, since it looks like you were the one who put acbuild into nix in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11889
base-commit: cd7cfcc9a22fe61d7ff08befece3894225f8d064
