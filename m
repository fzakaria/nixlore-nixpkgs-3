From: "Alexander Krupenkin" <mail@akru.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] parity: 1.8.7 -> 1.8.9; parity-beta: 1.9.0 -> 1.9.2
Date: Wed, 31 Jan 2018 04:54:24 +0000
Message-ID: <34441.patch.acac200b4e0f@nixpkgs.nixlore.dev>
In-Reply-To: <34441@nixpkgs.nixlore.dev>
References: <34441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34441/commits/acac200b4e0faa077892605cb64ee2ab66aa109e
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/parity/beta.nix    | 6 +++---
 pkgs/applications/altcoins/parity/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/altcoins/parity/beta.nix b/pkgs/applications/altcoins/parity/beta.nix
index 3773845c5384..fc49a4efb06d 100644
--- a/pkgs/applications/altcoins/parity/beta.nix
+++ b/pkgs/applications/altcoins/parity/beta.nix
@@ -1,7 +1,7 @@
 let
-  version     = "1.9.0";
-  sha256      = "1m34960yq8s6qjdshlm9brghi9dgfnk18nfk8vzjfpsk7x7hcmli";
-  cargoSha256 = "1vs56v7v02bfqrn9qx1wqbgzvrmaj0awy94w7iyib8zh8xkw8k7i";
+  version     = "1.9.2";
+  sha256      = "0dhjqp23qqypdvnxcqgbc2jrjx0pbnf465f9m99r3y0i37lkdrd5";
+  cargoSha256 = "1vdvqs6ligp5fkw5s7v44vwqwz5dqa0ipilx0piz6swz0drilima";
   patches     = [ ./patches/vendored-sources-1.9.patch ];
 in
   import ./parity.nix { inherit version sha256 cargoSha256 patches; }
diff --git a/pkgs/applications/altcoins/parity/default.nix b/pkgs/applications/altcoins/parity/default.nix
index 85add8cf89f1..8676aa6d2bf7 100644
--- a/pkgs/applications/altcoins/parity/default.nix
+++ b/pkgs/applications/altcoins/parity/default.nix
@@ -1,7 +1,7 @@
 let
-  version     = "1.8.7";
-  sha256      = "1bpkkf9yl2zpj7yzr34hf5kmn8mkj97ngwlmlgzvm38n04fbf05h";
-  cargoSha256 = "1mf2xgj192h0kdb7b4wrh5cj1dgnjkjjvs0hw3bp1b3vc25rfbhz";
+  version     = "1.8.9";
+  sha256      = "0pqr85rlbi001swp16p5rqhmhqn0fbdb6cldg3idzplhnh82hhrp";
+  cargoSha256 = "1d8j9hlnks0yph1l2ny7dw05ha0dg2w22sznms9xwz7rgh44k6c9";
   patches     = [ ./patches/vendored-sources-1.8.patch ];
 in
   import ./parity.nix { inherit version sha256 cargoSha256 patches; }
