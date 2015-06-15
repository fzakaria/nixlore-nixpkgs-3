From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Mariadb darwin
Date: Mon, 15 Jun 2015 14:29:54 +0000
Message-ID: <8347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8347
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully compiled mariadb and ncurses on darwin with these patches in place.
I have also tested compilation on linux.

Mariadb - remove TokuDB, change some compiler flags
Ncurses - build shared lib on darwin, support `.dylib` shared lib suffix

The ncurses postInstall script is getting a bit messy. Not sure how to really improve it though.

@wkennington @shlevy @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8347
base-commit: dbf1e0fb53090bb888b0b759c5676329551dc77e
