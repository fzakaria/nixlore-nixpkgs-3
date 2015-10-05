From: "enomsg" <enomsg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive-moderntimeline: 0.8 (broken) -> 0.9 (close #9612)
Date: Mon, 05 Oct 2015 05:28:54 +0000
Message-ID: <10235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10235
X-GitHub-Login: enomsg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v0.8 build was broken because the CTAN package updated to v0.9 and
CTAN doesn't keep old versions of packages.

Besides bumping the version, this commit changes the src url from the
unversioned CTAN link (which would break the derivation every time a new
version of the package released, as it did yesterday) to the versioned
Github release link.

(cherry picked from commit 126d8dba964b3c058399ffe38ba0b99e6194c98d)

Conflicts:
    pkgs/tools/typesetting/tex/texlive/moderntimeline.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10235
base-commit: b373bf9c7d54827504781009efbb4bee15856d86
