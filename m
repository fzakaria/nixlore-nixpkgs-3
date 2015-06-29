From: "akaWolf" <akaWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Updated qtox to the last version
Date: Mon, 29 Jun 2015 17:54:36 +0000
Message-ID: <8563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8563
X-GitHub-Login: akaWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For adding the latest qtox version, I've splitted qtox and filteraudio to different packages and updated libtoxcore.
Since .pro file of qtox has hardcoded paths, I've added NIX_CFLAGS_COMPILE with appropriate content.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8563
base-commit: 6f6be9bf2a2206b946e19cc5788cf9cbd32f4e8f
