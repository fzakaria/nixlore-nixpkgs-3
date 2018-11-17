From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/doc/manual/configuration/modularity.xml
Date: Sat, 17 Nov 2018 15:01:52 +0000
Message-ID: <50503.patch.9c1a6e6b7d9a@nixpkgs.nixlore.dev>
In-Reply-To: <50503@nixpkgs.nixlore.dev>
References: <50503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50503/commits/9c1a6e6b7d9a09822752bc751fedb590a0f24f90
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Baughn <svein@google.com>
---
 nixos/doc/manual/configuration/modularity.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/modularity.xml b/nixos/doc/manual/configuration/modularity.xml
index 0f674bfdd751..cda36eba25c1 100644
--- a/nixos/doc/manual/configuration/modularity.xml
+++ b/nixos/doc/manual/configuration/modularity.xml
@@ -130,7 +130,7 @@ nix-repl> map (x: x.hostName) config.<xref linkend="opt-services.httpd.virtualHo
 
  <para>
    While abstracting your configuration, you may find it useful to generate
-   modules using code, instead of writing files. This is also an option; the
+   modules using code, instead of writing files. The example
    below would have the same effect as importing a file which sets those
    options.
    <screen>
