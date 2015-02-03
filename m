From: "lukaslihotzki" <lukaslihotzki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia: install selected version of 32-bit library
Date: Tue, 03 Feb 2015 21:11:20 +0000
Message-ID: <6127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6127
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this commit, NixOS installs the newest 32-bit nvidia libraries despite a selected legacy version. This leads to problems in 32-bit applications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6127
base-commit: d034aa11ee099507e291e9d6773fb3ec3feb011f
