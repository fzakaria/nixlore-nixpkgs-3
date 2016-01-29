From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepass: 2.30 -> 2.31
Date: Fri, 29 Jan 2016 20:50:13 +0000
Message-ID: <12681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12681
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also replaces the keepass.patch with sed, as the patch was having problems with newlines.

I've tested this by opening a keepass file, tried with and without the keefox plugin (but have not checked if the plugin is actually usable).

CC @fignuts @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12681
base-commit: 0a13e4a2f33f210606a10c2cc346df918cf0c2a1
