From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: remove duplicate section from release notes
Date: Sun, 02 Jun 2019 14:20:45 +0000
Message-ID: <62511.patch.ce778b829255@nixpkgs.nixlore.dev>
In-Reply-To: <62511@nixpkgs.nixlore.dev>
References: <62511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62511/commits/ce778b8292552640aed087d977b9326d83c9725a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 22 +++-------------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index f7a571258251..097863f0f4b1 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -112,27 +112,11 @@
       </link>
     </para>
    </listitem>
-  </itemizedlist>
- </section>
-
- <section xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xmlns:xi="http://www.w3.org/2001/XInclude"
-         version="5.0"
-         xml:id="sec-release-19.09-incompatibilities">
-  <title>Backward Incompatibilities</title>
-
-  <para>
-   When upgrading from a previous release, please be aware of the following
-   incompatible changes:
-  </para>
-
-  <itemizedlist>
    <listitem>
     <para>
-        The limesurvey apache subservice was replaced with a full NixOS module.
-        One can configure it using the <option>services.limesurvey.enable</option>
-        and <option>services.limesurvey.virtualHost</option> options.
+      The limesurvey apache subservice was replaced with a full NixOS module.
+      One can configure it using the <option>services.limesurvey.enable</option>
+      and <option>services.limesurvey.virtualHost</option> options.
     </para>
    </listitem>
   </itemizedlist>
