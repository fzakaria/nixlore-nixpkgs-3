From: "juanqp07" <odioelmando2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nori-cli: fix package formatting
Date: Mon, 09 Nov 2026 19:16:53 +0000
Message-ID: <585652.patch.b6204a56817c@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/b6204a56817c0234755c5c1c5b3cc3416744db17
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191653.7xberDVnZPbOAwn1XIfJaqj2AVKGqe6P-UknVzzWkN4@z>

---
 pkgs/by-name/no/nori-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
index 090b48f3e1d6..4a4103fcbf02 100644
--- a/pkgs/by-name/no/nori-cli/package.nix
+++ b/pkgs/by-name/no/nori-cli/package.nix
@@ -59,10 +59,10 @@ buildFHSEnv (
     targetPkgs =
       pkgs:
       fhsDefaults.targetPkgs pkgs
-      ++ ([
+      ++ [
         alsa-lib
         webkitgtk_4_1
-      ]);
+      ];
 
     profile = ''
       export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
