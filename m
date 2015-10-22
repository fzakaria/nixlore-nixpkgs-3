From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: gfortran: add needed inputs, patches, flags and other fixes
Date: Thu, 22 Oct 2015 11:59:28 +0000
Message-ID: <10532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10532
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK gfortran for darwin has been broken for some time. This adds input for the new darwin stdenv, patches hardcoded paths from sources, uses configure flags from homebrew recipe. I've been using this with mathplotlib (or was it scipy, who required gfortran) and R.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10532
base-commit: 763ad3372a9719f1187d800edbbb21a82180b143
