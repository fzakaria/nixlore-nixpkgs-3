From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ceph: add riscv64-linux support
Date: Sun, 06 Sep 2026 18:56:46 +0000
Message-ID: <560645.patch.a238e5cc313d@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/a238e5cc313d920588fea91d5d5e8d6b257afdd6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260906185646.-o_nYrhPrb6uWN18UPDtEWO64DRtkF75zoGmTC8_5NY@z>

---
 pkgs/by-name/ce/ceph/meta.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ce/ceph/meta.nix b/pkgs/by-name/ce/ceph/meta.nix
index 1fc76a36d0a1..e83ea53a1196 100644
--- a/pkgs/by-name/ce/ceph/meta.nix
+++ b/pkgs/by-name/ce/ceph/meta.nix
@@ -20,5 +20,6 @@ description: {
   platforms = [
     "x86_64-linux"
     "aarch64-linux"
+    "riscv64-linux"
   ];
 }
