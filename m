From: "Mateusz Piotrowski" <0mp@FreeBSD.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix a typo
Date: Tue, 10 Dec 2019 15:06:43 +0000
Message-ID: <75441.patch.fae087b60362@nixpkgs.nixlore.dev>
In-Reply-To: <75441@nixpkgs.nixlore.dev>
References: <75441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75441/commits/fae087b603629282352958ae2f7b1413c02beae6
X-GitHub-Login: 0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/installing.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 5655295871e1..4041b4ad163a 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -478,7 +478,7 @@ Retype new UNIX password: ***</screen>
      shows what packages are available, and
 <screen>
 <prompt>$ </prompt>nix-env -f '&lt;nixpkgs&gt;' -iA w3m</screen>
-     install the <literal>w3m</literal> browser.
+     installs the <literal>w3m</literal> browser.
     </para>
    </listitem>
   </orderedlist>
