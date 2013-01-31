From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] unify intltool
Date: Thu, 31 Jan 2013 15:48:15 +0000
Message-ID: <293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO:
    - It's no longer GNOME package.
    - It seems best for everyone to use the newest version.

I'm pushing against **x-updates** because IMO quite a lot packages depend on it (some may need updating, let hydra find out before merging to master).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/293
base-commit: 539d9bc1aff34dcaa74eb52034c9420bf866fcc6
