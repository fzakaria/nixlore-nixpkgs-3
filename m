From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/63] perlPackages.EmailSender: 2.603 -> 2.604
Date: Mon, 28 Dec 2026 03:12:47 +0000
Message-ID: <608321.patch.978727fe50b9@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/978727fe50b9ed2c1c3f19b6f89faa2702666eac
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0ba7a20dea56..12592f905c41 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -12250,10 +12250,10 @@ with self;
 
   EmailSender = buildPerlPackage {
     pname = "Email-Sender";
-    version = "2.603";
+    version = "2.604";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-Sender-2.603.tar.gz";
-      hash = "sha256-nW8qShs3TAKFNZmWZz+Rn5rslRnYjFUQBnn4i56+AHU=";
+      url = "mirror://cpan/authors/id/R/RJ/RJBS/Email-Sender-2.604.tar.gz";
+      hash = "sha256-KMj0B/s4WDl6oBsZ03FqPAKQ2KHVurhondo1sUImNN0=";
     };
     buildInputs = [ CaptureTiny ];
     propagatedBuildInputs = [
