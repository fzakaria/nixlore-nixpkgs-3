From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libspotify: add darwin library
Date: Sat, 06 Jul 2013 09:15:37 +0000
Message-ID: <719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/719
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also fixed `pyspotify` for darwin in this PR

This won't build successfully until https://github.com/NixOS/nixpkgs/pull/720 is merged.
- `install_name_tool`: add expression
- `libspotify`: add darwin library, add install_name_tool expression
- `pyspotify`: use install_name_tool to have _spotify.so point to the correct
  libspotify.dylib, update to latest version

---
GitHub: https://github.com/NixOS/nixpkgs/pull/719
base-commit: da7db90068a435c754110f6aea315c7b6aca772b
