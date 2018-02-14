From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Removing decimal from handle
Date: Wed, 14 Feb 2018 22:17:06 +0000
Message-ID: <34984.patch.6a569a94050e@nixpkgs.nixlore.dev>
In-Reply-To: <34984@nixpkgs.nixlore.dev>
References: <34984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34984/commits/6a569a94050ea66e2fead23b69c96592112c9811
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index aaf5ef06617c..d693c7f6bd06 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -7,7 +7,6 @@
   to ping a package @<handle>), and <Real Name> is your real name, not
   a pseudonym. Please keep the list alphabetically sorted. */
 {
-  0x4A6F = "Joachim Ernst <0x4A6F@shackspace.de>";
   a1russell = "Adam Russell <adamlr6+pub@gmail.com>";
   aaronschif = "Aaron Schif <aaronschif@gmail.com>";
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
@@ -757,6 +756,7 @@
   womfoo = "Kranium Gikos Mendoza <kranium@gikos.net>";
   wscott = "Wayne Scott <wsc9tt@gmail.com>";
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
+  x4A6F = "Joachim Ernst <0x4A6F@shackspace.de>";
   xaverdh = "Dominik Xaver Hörl <hoe.dom@gmx.de>";
   xnwdd = "Guillermo NWDD <nwdd+nixos@no.team>";
   xurei = "Olivier Bourdoux <olivier.bourdoux@gmail.com>";
