From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] texlive: 2016 -> 2017
Date: Wed, 11 Oct 2017 22:42:28 +0000
Message-ID: <30332.patch.eefa8d4191c1@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332/commits/eefa8d4191c113e8c325ff799bd2ac04e93a7e09
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmtutil has started to report number of failed formats in its return code. One
could regenerate the share/texmf/web2c/fmtutil.cnf to only include available
.ini files, but simpler solution is to ignore the return code.
---
 pkgs/tools/typesetting/tex/texlive/bin.nix    |   11 +-
 .../tools/typesetting/tex/texlive/combine.nix |    2 +-
 .../tools/typesetting/tex/texlive/default.nix |    9 +-
 .../typesetting/tex/texlive/fixedHashes.nix   | 6030 +++++++++--------
 pkgs/tools/typesetting/tex/texlive/pkgs.nix   | 3733 +++++++---
 5 files changed, 6195 insertions(+), 3590 deletions(-)

[nixlore: this patch is 754142 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/combine.nix b/pkgs/tools/typesetting/tex/texlive/combine.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/pkgs.nix b/pkgs/tools/typesetting/tex/texlive/pkgs.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/eefa8d4191c113e8c325ff799bd2ac04e93a7e09.patch
