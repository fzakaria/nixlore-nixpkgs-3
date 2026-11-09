From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] nori: address packaging review feedback
Date: Mon, 09 Nov 2026 19:17:09 +0000
Message-ID: <585652.patch.6c3a35f775fa@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/6c3a35f775fa5581345ae68a368277daa3313bde
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191709.jSGHIcKuXuPMLHWURzqrgsN8c-iNQkC0WseCacxk0L8@z>

---
 pkgs/by-name/no/nori-cli/Cargo.lock  | 11124 -------------------------
 pkgs/by-name/no/nori-cli/common.nix  |    22 -
 pkgs/by-name/no/nori-cli/package.nix |    35 +-
 pkgs/by-name/no/nori/common.nix      |    22 -
 pkgs/by-name/no/nori/package.nix     |    61 +-
 5 files changed, 79 insertions(+), 11185 deletions(-)
 delete mode 100644 pkgs/by-name/no/nori-cli/Cargo.lock
 delete mode 100644 pkgs/by-name/no/nori-cli/common.nix
 delete mode 100644 pkgs/by-name/no/nori/common.nix

[nixlore: this patch is 282796 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nori-cli/Cargo.lock b/pkgs/by-name/no/nori-cli/Cargo.lock
diff --git a/pkgs/by-name/no/nori-cli/common.nix b/pkgs/by-name/no/nori-cli/common.nix
diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
diff --git a/pkgs/by-name/no/nori/common.nix b/pkgs/by-name/no/nori/common.nix
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6c3a35f775fa5581345ae68a368277daa3313bde.patch
