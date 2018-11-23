From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [staging-18.09] backport nss, libpng & sqlite updates
Date: Fri, 23 Nov 2018 18:41:06 +0000
Message-ID: <50963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50963
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the backport of the PRs #50374 & #46852.

Both of which will be required in a few weeks from now for the firefox bump.

As previously discussed with @vcunat in https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438994359 we should wait until those changes arrive in unstable/passed initial testing.

Feel free to merge whenever you feel the time is right. Preferably in time for the Firefox release ;)

/cc @dtzWill (since he dealt with the sqlite upgrade)
/cc @samueldr (the other release manager of 18.09)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50963
base-commit: 9f5c1566d260228030c2a7189b1a9de03a373bc5
