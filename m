From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/CODEOWNERS: add podman team
Date: Sat, 16 May 2020 04:10:39 +0000
Message-ID: <87926.patch.89b6d5f175e2@nixpkgs.nixlore.dev>
In-Reply-To: <87926@nixpkgs.nixlore.dev>
References: <87926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87926/commits/89b6d5f175e276acdacfdaee2b0bb2e141076ab9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 211779a470e3..93688a326fed 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -187,3 +187,9 @@
 /pkgs/build-support/build-pecl.nix       @etu
 /pkgs/development/interpreters/php       @etu
 /pkgs/top-level/php-packages.nix         @etu
+
+# Podman, CRI-O modules and related
+/nixos/modules/virtualisation/containers.nix @NixOS/podman
+/nixos/modules/virtualisation/cri-o.nix      @NixOS/podman
+/nixos/modules/virtualisation/podman.nix     @NixOS/podman
+/nixos/tests/podman.nix                      @NixOS/podman
