From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/72] rPackages.rvisual: mark broken
Date: Sat, 05 Dec 2026 20:28:30 +0000
Message-ID: <598093.patch.99d3a3e330cd@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/99d3a3e330cda4bef566b89c335e884bb094c195
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202830.zUI6WqM5qTP-uvkB3A-V8vRQhq4pnnQQUPDYDnnyTXg@z>

---
 pkgs/development/r-modules/cran-packages.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
index 679768c6b339..4fdc609b6b9f 100644
--- a/pkgs/development/r-modules/cran-packages.json
+++ b/pkgs/development/r-modules/cran-packages.json
@@ -152067,7 +152067,8 @@
       "version": "0.3.0",
       "spdx": ["MIT"],
       "sha256": "1jb1lpj7l6m70zj7dyp8n53sqimlbfdnfwadwlln0di0hf10r8fn",
-      "depends": ["DBI", "DT", "bslib", "dplyr", "glue", "htmltools", "httr2", "jsonlite", "readxl", "rlang", "rstudioapi", "shiny"]
+      "depends": ["DBI", "DT", "bslib", "dplyr", "glue", "htmltools", "httr2", "jsonlite", "readxl", "rlang", "rstudioapi", "shiny"],
+      "broken": true
     },
     "rvkstat": {
       "name": "rvkstat",
