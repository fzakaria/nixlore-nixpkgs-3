From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] texlive: 2015 -> 2016
Date: Tue, 21 Jun 2016 10:24:51 +0000
Message-ID: <16391.patch.7de41b9a4b98@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391/commits/7de41b9a4b98d37d21b5ff81a37c06acd9af77dc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: only basic testing has been done so far; also see FIXME items.

AMENDed to reduce git history size significantly:
 - fix 2015->2016 bugs in fixedHashes.nix
 - purge all sha512 from pkgs.nix
---
 .../tools/typesetting/tex/texlive-new/bin.nix |    19 +-
 .../typesetting/tex/texlive-new/default.nix   |    35 +-
 .../tex/texlive-new/fixedHashes.nix           |  5468 ++---
 .../typesetting/tex/texlive-new/pkgs.nix      | 16488 +++++++++-------
 .../typesetting/tex/texlive-new/tl2nix.sed    |     8 +-
 5 files changed, 12159 insertions(+), 9859 deletions(-)

[nixlore: this patch is 1284299 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive-new/bin.nix b/pkgs/tools/typesetting/tex/texlive-new/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/default.nix b/pkgs/tools/typesetting/tex/texlive-new/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive-new/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix b/pkgs/tools/typesetting/tex/texlive-new/pkgs.nix
diff --git a/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive-new/tl2nix.sed

The whole patch: https://github.com/NixOS/nixpkgs/commit/7de41b9a4b98d37d21b5ff81a37c06acd9af77dc.patch
