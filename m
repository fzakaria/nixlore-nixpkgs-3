From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] geoip: Install geolite database by default
Date: Wed, 15 Apr 2015 21:30:33 +0000
Message-ID: <7401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7401
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the geoiplookup command work without special parameters and
it establishes a directory that is mentioned in the man page.
(/nix/store/_geoip_/share/GeoIP/)

@7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7401
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
