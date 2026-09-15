From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] hindsight-api-slim: relax sqlalchemy dependency
Date: Tue, 15 Sep 2026 07:14:57 +0000
Message-ID: <563493.patch.32c60df3937b@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493/commits/32c60df3937b76db8dc9e466915ce5dbf11514bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915071457.ctxJc1No5Pz5kvLe3KPeW5o3xMa_QzZdHgZx8fzfpkE@z>

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/by-name/hi/hindsight-api-slim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/hindsight-api-slim/package.nix b/pkgs/by-name/hi/hindsight-api-slim/package.nix
index 13ed9d2ff4e1..678ce421d4a2 100644
--- a/pkgs/by-name/hi/hindsight-api-slim/package.nix
+++ b/pkgs/by-name/hi/hindsight-api-slim/package.nix
@@ -43,6 +43,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     "opentelemetry-exporter-otlp-proto-http"
     "opentelemetry-semantic-conventions"
     "greenlet"
+    "sqlalchemy"
   ];
 
   dependencies =
