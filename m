From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] release-notes: mention the mptcp module
Date: Wed, 04 Sep 2019 08:18:51 +0000
Message-ID: <68092.patch.6f9e2a9b3205@nixpkgs.nixlore.dev>
In-Reply-To: <68092@nixpkgs.nixlore.dev>
References: <68092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68092/commits/6f9e2a9b3205ee48d1df40cbd87e506fde101dce
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1909.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 4102fe206e19..34428d024f75 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -154,6 +154,10 @@
     <para>
      <literal>./programs/dwm-status.nix</literal>
     </para>
+    <para>
+      <literal>./nixos/modules/services/networking/mptcp/default.nix</literal> brings multipath TCP support to nixos.
+      It can be enabled via <option>networking.mptcp.enable</option>.
+    </para>
    </listitem>
    <listitem>
     <para>
