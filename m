From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libid3tag + mpd fixes/cleanup
Date: Mon, 16 Jun 2014 20:25:32 +0000
Message-ID: <2973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2973
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libid3tag has some bugs that upstream won't patch (inactive project as far as I can tell). I scoured the net and found some old patches by Debian that fix the problem. mpd now no longer goes OOM at database update.

I removed no longer used MPD flags while I was at it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2973
base-commit: c585786c1fccaac001ef7e20227219e0aabef696
