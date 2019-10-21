From: "David Kleuker" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Doc: fix language
Date: Mon, 21 Oct 2019 08:48:48 +0000
Message-ID: <71516.patch.590789f02367@nixpkgs.nixlore.dev>
In-Reply-To: <71516@nixpkgs.nixlore.dev>
References: <71516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71516/commits/590789f02367d7e24f11b912b007a2d96fca7330
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was doubled
---
 nixos/doc/manual/release-notes/rl-1909.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 8bd353a34304..4102fe206e19 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -543,7 +543,7 @@
    <listitem>
      <para>
       The <option>networking.useDHCP</option> option is unsupported in combination with
-      <option>networking.useNetworkd</option> in anticipation of defaulting to it by default.
+      <option>networking.useNetworkd</option> in anticipation of defaulting to it.
       It has to be set to <literal>false</literal> and enabled per
       interface with <option>networking.interfaces.&lt;name&gt;.useDHCP = true;</option>
     </para>
