From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] heroic: add dpkg
Date: Thu, 26 Nov 2026 01:45:04 +0000
Message-ID: <593389.patch.88476a48ec4c@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389/commits/88476a48ec4c7a0963a29503744316e71b78f9ed
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014504.pvf3iUQGUqDPvwp5jcpMh-bZYAHTZiQVuydlHCqgons@z>

---
 pkgs/by-name/he/heroic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index f7d62f0e0942..0cfec54e981a 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -25,6 +25,7 @@ steam.buildRuntimeEnv {
       heroic-unwrapped
       pkgs.cabextract
       pkgs.curl
+      pkgs.dpkg
       pkgs.rsync
       pkgs.unzip
       # winetricks and heroic look for `7z`
