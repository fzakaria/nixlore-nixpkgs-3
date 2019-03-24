From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildRustCrate: A few imports from crates.io
Date: Sun, 24 Mar 2019 18:27:41 +0000
Message-ID: <58212.patch.620d5bdb48af@nixpkgs.nixlore.dev>
In-Reply-To: <58212@nixpkgs.nixlore.dev>
References: <58212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58212/commits/620d5bdb48afa8008c3ae8d5bedd3bcf69057518
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/crates-io.nix | 11337 ++++++++++++++++++++++--
 1 file changed, 10598 insertions(+), 739 deletions(-)

[nixlore: this patch is 543877 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/build-support/rust/crates-io.nix b/pkgs/build-support/rust/crates-io.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/620d5bdb48afa8008c3ae8d5bedd3bcf69057518.patch
