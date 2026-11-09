From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nori-cli: keep package sources self-contained
Date: Mon, 09 Nov 2026 19:17:04 +0000
Message-ID: <585652.patch.abd1ca4c7ab8@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/abd1ca4c7ab81846a341dae65bd5f4fdb4754980
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191704.kcxhB3TFIoO0rK5hPvUGDyCq2MtO1wQeXagurOF6au8@z>

---
 pkgs/by-name/no/nori-cli/Cargo.lock  | 11124 +++++++++++++++++++++++++
 pkgs/by-name/no/nori-cli/common.nix  |    22 +
 pkgs/by-name/no/nori-cli/package.nix |     2 +-
 3 files changed, 11147 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/no/nori-cli/Cargo.lock
 create mode 100644 pkgs/by-name/no/nori-cli/common.nix

[nixlore: this patch is 276585 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nori-cli/Cargo.lock b/pkgs/by-name/no/nori-cli/Cargo.lock
diff --git a/pkgs/by-name/no/nori-cli/common.nix b/pkgs/by-name/no/nori-cli/common.nix
diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/abd1ca4c7ab81846a341dae65bd5f4fdb4754980.patch
