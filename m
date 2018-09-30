From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix minor typo per reviewer feedback
Date: Sun, 30 Sep 2018 12:11:16 +0000
Message-ID: <47554.patch.7180706a66c2@nixpkgs.nixlore.dev>
In-Reply-To: <47554@nixpkgs.nixlore.dev>
References: <47554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47554/commits/7180706a66c205fd503bc8b8df378de39a8eb56d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index 7a393edb8fbc..9cb5b93f27cb 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -107,7 +107,7 @@
    </listitem>
    <listitem>
      <para>
-       The <literal>light</literal> module no longer use setuids binary, but
+       The <literal>light</literal> module no longer uses setuid binaries, but
        udev rules. As a consequence users of that module have to belong to the
        <literal>video</literal> group in order to use the executable
        (i.e. <literal>users.users.yourusername.extraGroups = ["video"];</literal>).
