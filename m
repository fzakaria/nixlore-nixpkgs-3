From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix systemd timer unit documentation
Date: Wed, 03 Oct 2018 12:40:32 +0000
Message-ID: <47752.patch.d8a555d81904@nixpkgs.nixlore.dev>
In-Reply-To: <47752@nixpkgs.nixlore.dev>
References: <47752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47752/commits/d8a555d81904b6c92c5ac0502235260111ff0e7a
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #36210
---
 nixos/modules/system/boot/systemd-unit-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
index 2cff25a8c854..5f2bec5c34ae 100644
--- a/nixos/modules/system/boot/systemd-unit-options.nix
+++ b/nixos/modules/system/boot/systemd-unit-options.nix
@@ -394,7 +394,7 @@ in rec {
         Each attribute in this set specifies an option in the
         <literal>[Timer]</literal> section of the unit.  See
         <citerefentry><refentrytitle>systemd.timer</refentrytitle>
-        <manvolnum>7</manvolnum></citerefentry> and
+        <manvolnum>5</manvolnum></citerefentry> and
         <citerefentry><refentrytitle>systemd.time</refentrytitle>
         <manvolnum>7</manvolnum></citerefentry> for details.
       '';
