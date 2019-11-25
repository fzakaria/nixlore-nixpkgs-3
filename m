From: "Jacek Galowicz" <jacek.galowicz@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeowners: add tfc as test-driver owner
Date: Mon, 25 Nov 2019 17:04:01 +0000
Message-ID: <74169.patch.faaf95ff6907@nixpkgs.nixlore.dev>
In-Reply-To: <74169@nixpkgs.nixlore.dev>
References: <74169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74169/commits/faaf95ff6907b018c62d9122d09d91da303aa760
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 6eda7473bf6b..d1086658a077 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -47,6 +47,9 @@
 /nixos/doc/manual/man-nixos-option.xml                @nbp
 /nixos/modules/installer/tools/nixos-option.sh        @nbp
 
+# NixOS integration test driver
+/nixos/lib/test-driver  @tfc
+
 # New NixOS modules
 /nixos/modules/module-list.nix @Infinisil
 
