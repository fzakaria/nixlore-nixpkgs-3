From: "devhell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual/rl-2009.xml: Fix literal closing tag
Date: Wed, 08 Apr 2020 16:18:27 +0000
Message-ID: <84733.patch.beae5a9caf03@nixpkgs.nixlore.dev>
In-Reply-To: <84733@nixpkgs.nixlore.dev>
References: <84733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84733/commits/beae5a9caf03fa7c3c0a5bedc8edd392d5349fa3
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cc: @flokli
---
 nixos/doc/manual/release-notes/rl-2009.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
index f875cef1cc34..cf7946ffb807 100644
--- a/nixos/doc/manual/release-notes/rl-2009.xml
+++ b/nixos/doc/manual/release-notes/rl-2009.xml
@@ -218,7 +218,7 @@ environment.systemPackages = [
     <para>
      The <package>notmuch</package> package move its emacs-related binaries and
      emacs lisp files to a separate output. They're not part
-     of the default <literal>out<literal> output anymore - if you relied on the
+     of the default <literal>out</literal> output anymore - if you relied on the
      <literal>notmuch-emacs-mua</literal> binary or the emacs lisp files, access them via
      the <literal>notmuch.emacs</literal> output.
     </para>
