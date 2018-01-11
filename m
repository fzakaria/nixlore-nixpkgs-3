From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] afew: set license
Date: Thu, 11 Jan 2018 23:30:52 +0000
Message-ID: <33758.patch.dcf60aa0dcce@nixpkgs.nixlore.dev>
In-Reply-To: <33758@nixpkgs.nixlore.dev>
References: <33758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33758/commits/dcf60aa0dcce7d6b7d7949946b574f7331c4aa22
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/afew/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/afew/default.nix b/pkgs/applications/networking/mailreaders/afew/default.nix
index 4752d2de645a..adbf843b877c 100644
--- a/pkgs/applications/networking/mailreaders/afew/default.nix
+++ b/pkgs/applications/networking/mailreaders/afew/default.nix
@@ -23,6 +23,7 @@ pythonPackages.buildPythonApplication rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/afewmail/afew;
     description = "An initial tagging script for notmuch mail";
+    license = licenses.isc;
     maintainers = with maintainers; [ garbas andir flokli ];
   };
 }
