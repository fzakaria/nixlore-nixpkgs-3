From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/68] rPackages.celda: 1.30.0 -> 1.30.1
Date: Sat, 05 Dec 2026 20:29:11 +0000
Message-ID: <598093.patch.b17f1161d20c@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/b17f1161d20c1d2b380ae152d21908188e61bc66
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202911.BpIiyLLtc6y_6ZhUn0YsT_0meEs8ls6WRysmuqgFC20@z>

---
 pkgs/development/r-modules/bioc-packages.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
index c713d48a716e..4f4d4e589104 100644
--- a/pkgs/development/r-modules/bioc-packages.json
+++ b/pkgs/development/r-modules/bioc-packages.json
@@ -9504,9 +9504,9 @@
     },
     "celda": {
       "name": "celda",
-      "version": "1.30.0",
+      "version": "1.30.1",
       "spdx": ["MIT"],
-      "sha256": "04g9rijcda5n2xpz3agci2map7k3jla9vzmwfsbxkcy0rgsfiyki",
+      "sha256": "0jl01p2i2c28s2r222sax71nm4vsglxidfm89sbjmf2bgnsq3igy",
       "depends": ["ComplexHeatmap", "Matrix", "RColorBrewer", "Rcpp", "RcppEigen", "Rtsne", "S4Vectors", "SingleCellExperiment", "SummarizedExperiment", "circlize", "data_table", "dbscan", "dendextend", "digest", "doParallel", "enrichR", "foreach", "ggdendro", "ggplot2", "ggrepel", "gridExtra", "gtable", "matrixStats", "pROC", "plyr", "reshape2", "scales", "stringr", "uwot", "withr"]
     },
     "cellNexus": {
