From: "Samarth Mehta" <48772286+samarthkeeptruckin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add vihag/terraform-provider-qubole to providers.txt
Date: Thu, 03 Oct 2019 23:49:03 +0000
Message-ID: <70359.patch.af5c0fda1ed9@nixpkgs.nixlore.dev>
In-Reply-To: <70359@nixpkgs.nixlore.dev>
References: <70359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70359/commits/af5c0fda1ed98ef3fa7cdaaabe1f5aa033c2ffe1
X-GitHub-Login: samarthkeeptruckin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding terraform provider for Qubole
---
 .../networking/cluster/terraform-providers/providers.txt       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.txt b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
index 286e3d6efe04..92031c7da862 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.txt
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.txt
@@ -20,3 +20,6 @@ tweag/terraform-provider-secret
 
 # include terraform-provider-segment
 ajbosco/terraform-provider-segment
+
+# include terraform-provider-qubole
+vihag/terraform-provider-qubole
