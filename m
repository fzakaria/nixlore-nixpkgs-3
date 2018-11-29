From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: backport parallel-make on macOS?
Date: Thu, 29 Nov 2018 21:28:24 +0000
Message-ID: <51251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51251
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Continues #51093. Parallel builds of `postgresql` have been disabled on darwin as a blunt fix. A patch was recently posted to the pgsql-bugs mailing list to fix this: https://git.postgresql.org/gitweb/?p=postgresql.git;a=patch;h=826eff57c4c23f77314ba7151d3dc506ce0fa24c

We may want to integrate this patch into nixpkgs, as the next upstream release is scheduled for February. I won't have time to do this, I'm afraid.

Ping @delroth , who can decide whether this is a worthwhile thing to backport, and close if not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51251
