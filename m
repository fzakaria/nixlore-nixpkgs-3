From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] libsForQt5.kdelibs4support: update XML paths
Date: Mon, 16 Oct 2017 00:43:48 +0000
Message-ID: <30457.patch.5abf6f15d78e@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/5abf6f15d78e514de58028411a0c7bcc220575b7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/kdelibs4support/default.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix b/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
index 6937a4056b28..07b66cae9c49 100644
--- a/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kdelibs4support/default.nix
@@ -25,7 +25,7 @@ mkDerivation {
     ktextwidgets kunitconversion kwindowsystem qtbase
   ];
   cmakeFlags = [
-    "-DDocBookXML4_DTD_DIR=${docbook_xml_dtd_45}/xml/dtd/docbook"
+    "-DDocBookXML4_DTD_DIR=${docbook_xml_dtd_45}/share/xml/dtd/docbook"
     "-DDocBookXML4_DTD_VERSION=4.5"
   ];
   outputs = [ "out" "dev" ];
