From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-terminal: use GIO_EXTRA_MODULES in wrapper
Date: Tue, 14 Jul 2015 19:53:04 +0000
Message-ID: <8817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8817
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using gnome-terminal outside of a Gnome session (in xmonad) and it fails to persist settings across restarts.  I get a message `Using the 'memory' GSettings backend.`

I've made the fix referenced in #5433 and #6331, which has fixed the issue for me.

Build has been tested against latest master.

cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8817
base-commit: 8b9c862ccde2fb9363b5fcca365dec1879a14293
