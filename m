From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] nori: build 1.3.5 from source
Date: Mon, 09 Nov 2026 19:17:03 +0000
Message-ID: <585652.patch.08dac9e87674@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/08dac9e87674afc26169cc077dd4c056f5a74e21
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191703.jAb-y7_9Z6qMwPTV6BYTrJCK-bLafq3vT8brhtLKlKA@z>

---
 pkgs/by-name/no/nori-cli/package.nix |   139 +-
 pkgs/by-name/no/nori/Cargo.lock      | 11124 +++++++++++++++++++++++++
 pkgs/by-name/no/nori/common.nix      |    22 +
 pkgs/by-name/no/nori/package.nix     |   162 +-
 4 files changed, 11351 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/no/nori/Cargo.lock
 create mode 100644 pkgs/by-name/no/nori/common.nix

[nixlore: this patch is 285473 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
diff --git a/pkgs/by-name/no/nori/Cargo.lock b/pkgs/by-name/no/nori/Cargo.lock
diff --git a/pkgs/by-name/no/nori/common.nix b/pkgs/by-name/no/nori/common.nix
diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/08dac9e87674afc26169cc077dd4c056f5a74e21.patch
