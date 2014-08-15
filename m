From: "vesten" <vesten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bar - Remove unnecessary dependencies and centralize version string.
Date: Fri, 15 Aug 2014 01:19:34 +0000
Message-ID: <3598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3598
X-GitHub-Login: vesten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peti recently accepted a pull request for LemonBoy's Bar Ain't recursive from meisternu. I happened to be working on a derivation for that as well and might have some efficiencies.

@meisternu I see you pushed this derivation along with bspwm - I use herbstluftwm w/o xinerama. The changes build, link, and install cleanly but I wanted to make sure I didn't miss anything you saw.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3598
base-commit: 785ed2b528322676a256fc14a2201773626f46bb
