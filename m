From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Plex: update plex, plexpass; fix plex module to restart
Date: Fri, 08 Apr 2016 17:58:26 +0000
Message-ID: <14539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14539
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my machines. Builds both plex and plexpass. Server works as usual. Every once in a while plex will fail to start on boot. Restarting on-failure should help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14539
base-commit: 9fa5c5d46141eedfa5343357a1eac252b44ba534
