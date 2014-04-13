From: "ertes" <ertes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassx: Renamed KeePassX 2.0 to keepassx2.
Date: Sun, 13 Apr 2014 01:35:11 +0000
Message-ID: <2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2233
X-GitHub-Login: ertes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the 2.0 version lacks a lot of important functionality a lot of
users want to go with the 0.4.3 version.  The two versions are
sufficiently different that having to tell nix not to update KeePassX to
version 2.0 on every machine quickly becomes awkward.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2233
base-commit: 7e37e4b5ee95da5e023410e350188186484a199c
