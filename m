From: "octalsrc" <octalsrc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive-moderntimeline: 0.8 (broken) -> 0.9
Date: Wed, 02 Sep 2015 17:42:16 +0000
Message-ID: <9612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9612
X-GitHub-Login: octalsrc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The v0.8 build was broken because the CTAN package updated to v0.9 and
CTAN doesn't keep old versions of packages.

Besides bumping the version, this commit changes the src url from the
unversioned CTAN link (which would break the derivation every time a new
version of the package released, as it did yesterday) to the versioned
Github release link.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9612
base-commit: 190a49e0464444550dccf4fb7b136f95ed47afe1
