From: =?utf-8?q?L=C3=A9o_Colisson?= <leo.colisson@ens-paris-saclay.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos docs: add link to nixos.org/nixos/options.html
Date: Wed, 12 Jun 2019 13:25:33 +0000
Message-ID: <63033.patch.bd1373a0675b@nixpkgs.nixlore.dev>
In-Reply-To: <63033@nixpkgs.nixlore.dev>
References: <63033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63033/commits/bd1373a0675bea585d08ddfc5791b7adcd5cdaec
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/customizing-packages.xml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/customizing-packages.xml b/nixos/doc/manual/configuration/customizing-packages.xml
index 03b5bb53197b..fdc40db462fa 100644
--- a/nixos/doc/manual/configuration/customizing-packages.xml
+++ b/nixos/doc/manual/configuration/customizing-packages.xml
@@ -17,7 +17,10 @@
  <warning>
   <para>
    Unfortunately, Nixpkgs currently lacks a way to query available
-   configuration options.
+   configuration options from command line. You can however go to
+   <link xlink:href="https://nixos.org/nixos/options.html"> this page</link> to
+   get the available options for the last stable version, or directly read the
+   module sources.
   </para>
  </warning>
 
