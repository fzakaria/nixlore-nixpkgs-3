From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-control-center: find gnome-shell search providers
Date: Thu, 17 Apr 2014 23:43:00 +0000
Message-ID: <2302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2302
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needed a patch to gnome-control-center, because it hardcoded its own datadir. The patch makes it use an env variable, or the datadir as fallback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2302
base-commit: a2a398fbda842594ab17d0b98f68dba4c51e49e8
