From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xbmc: add libmad to LD_LIBRARY_PATH to enable mp3 file playback
Date: Sat, 13 Sep 2014 14:46:00 +0000
Message-ID: <4064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4064
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xbmc tries to dynamically open libmad.so.0, fails -> no mp3 playback. Complains in xbmc.log. Fixing this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4064
base-commit: 0047db47bd989e4928109289f583ee8f3ede1964
