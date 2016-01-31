From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powertop: fix hard coded path to xset
Date: Sun, 31 Jan 2016 00:06:18 +0000
Message-ID: <12707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12707
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added xorg.xset dependency for the powertop -c
  command
- Added substituteInPlace to correct
  the path to xset in src/calibrate/calibrate.cpp
- Referenced in :
  https://github.com/NixOS/nixpkgs/issues/12662

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12707
base-commit: 65e5a727ebb6528e707322045beb63538261bf76
