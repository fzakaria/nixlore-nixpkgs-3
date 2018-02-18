From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Sun, 18 Feb 2018 16:10:38 +0000
Message-ID: <35125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds, but it's otherwise untested.

I'm only concerned about the libpqxx update: it fixes the language issues rejected by gcc7, but it's a larger update, so there's some chance there was a semantic change that didn't break the build.  Therefore I'm not merging this until it gets some testing or someone knowing the Hydra's source verifies it's OK.  /cc maintainer @edolstra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35125
base-commit: 36b0efc12f43da365b8d24db8f6c331edb8c2df2
