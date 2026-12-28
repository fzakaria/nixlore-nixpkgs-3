From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: relax dep python-dateutil python-dateutil in upstream oci-cli is set to `python-dateutil>=2.5.3,<3.0.0`` currently in nixpkgs dateutil is on version 4
Date: Mon, 28 Dec 2026 10:11:01 +0000
Message-ID: <608403.patch.d83d1c81146e@nixpkgs.nixlore.dev>
In-Reply-To: <608403@nixpkgs.nixlore.dev>
References: <608403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608403/commits/d83d1c81146ede86b1fb1eb975ffe467656523eb
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index adc4b38ac367..791f42cbc7e1 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -72,6 +72,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     "cryptography"
     "oci"
     "prompt-toolkit"
+    "python-dateutil"
     "pyOpenSSL"
     "terminaltables"
     "certifi"
