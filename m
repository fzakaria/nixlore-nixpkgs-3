From: "mpashton" <mpashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updated version of abcde to 2.5.4
Date: Tue, 30 Oct 2012 00:20:45 +0000
Message-ID: <178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178
X-GitHub-Login: mpashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added support for MusicBrainz queries to abcde package
- Added new dependencies to abcde: mkcue, eject, perl, MusicBrainz, MusicBrainzDiscID
- libdiscid version in pkg-config was incorrect; patched libdiscid to fix
- Added WebServices::MusicBrainz Perl module
- Added MusicBrainz::DiscID Perl module
- Commented out XSLoader Perl module since it was broken, no packages depend on it,
  and it has been incorporated into the Perl core

Most of these changes are to add MusicBrainz support to abcde. They don't appear to affect other packages.

This is my first pull request for NixOS. Apologies in advance in the likely event that I screwed something up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/178
base-commit: 472c5a5d77404831ea604f3bf76c1da64be1be01
