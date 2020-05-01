From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-combined: add systemd-networkd-ipv6-prefix-delegation test
Date: Fri, 01 May 2020 13:34:58 +0000
Message-ID: <86471.patch.6ec01c7dac72@nixpkgs.nixlore.dev>
In-Reply-To: <86471@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471/commits/6ec01c7dac726ca46fe180aa50f00dc0d3a8ccb2
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 2753fd6d6389..ece2d091f5ad 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -111,6 +111,7 @@ in rec {
         (onFullSupported "nixos.tests.networking.scripted.sit")
         (onFullSupported "nixos.tests.networking.scripted.static")
         (onFullSupported "nixos.tests.networking.scripted.vlan")
+        (onFullSupported "nixos.tests.systemd-networkd-ipv6-prefix-delegation")
         (onFullSupported "nixos.tests.nfs3.simple")
         (onFullSupported "nixos.tests.nfs4.simple")
         (onFullSupported "nixos.tests.openssh")
