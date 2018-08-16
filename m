From: "Ben Wolsieffer" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix documentation of default option priority
Date: Thu, 16 Aug 2018 18:32:06 +0000
Message-ID: <45130.patch.cb612700f078@nixpkgs.nixlore.dev>
In-Reply-To: <45130@nixpkgs.nixlore.dev>
References: <45130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45130/commits/cb612700f078ac5350450719f6ea83b12b856b17
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-def.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/option-def.xml b/nixos/doc/manual/development/option-def.xml
index 580a5afd58cd..916870328ba2 100644
--- a/nixos/doc/manual/development/option-def.xml
+++ b/nixos/doc/manual/development/option-def.xml
@@ -65,7 +65,7 @@ config = {
    A module can override the definitions of an option in other modules by
    setting a <emphasis>priority</emphasis>. All option definitions that do not
    have the lowest priority value are discarded. By default, option definitions
-   have priority 1000. You can specify an explicit priority by using
+   have priority 100. You can specify an explicit priority by using
    <varname>mkOverride</varname>, e.g.
 <programlisting>
 services.openssh.enable = mkOverride 10 false;
