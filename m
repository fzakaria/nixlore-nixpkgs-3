From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Get glib, gtk+, harfbuzz and pango working on Darwin
Date: Tue, 06 May 2014 01:13:45 +0000
Message-ID: <2532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2532
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patch I'm able to build the `threadscope` utility for Haskell.

Note that Xquartz must be installed on Mavericks, as 10.9 does not ship with X11 anymore.  I built against Xquartz 2.7.5, the latest version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2532
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
