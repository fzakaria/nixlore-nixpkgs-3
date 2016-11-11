From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tetex: Remove (?)
Date: Fri, 11 Nov 2016 20:44:56 +0000
Message-ID: <20349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20349
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#4491

TeTeX is now considered obsolete and the URLs have been changed to ftp://tug.ctan.org/tex-archive/obsolete/systems/unix/teTeX/3.0/distrib/

This PR proposes to remove the package. If somebody really wants it, we would need to change the URLs (and switch MD5 to SHA256).

/cc maintainer @lovek323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20349
base-commit: 3a6f99765c965775f37b0ef97056994327fed4c9
