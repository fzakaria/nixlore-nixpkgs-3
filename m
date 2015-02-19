From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add new package charybdis ircd
Date: Thu, 19 Feb 2015 18:51:00 +0000
Message-ID: <6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6457
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From their website http://atheme.org/projects/charybdis.html:

> charybdis is an ircd used on various networks either as itself, or as the basis of a customized IRC server implementation. A derivative of charybdis, ircd-seven powers freenode, which is the largest IRC network in the world.

I've picked a git version because there were some security-related fixes. I use this with in production with NixOS for a small IRC network. I also have a NixOS module but that needs some cleanup. PR will follow.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6457
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
