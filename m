From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update doc/stdenv.xml
Date: Sun, 25 Nov 2018 01:51:22 +0000
Message-ID: <51005.patch.eae491cabb17@nixpkgs.nixlore.dev>
In-Reply-To: <51005@nixpkgs.nixlore.dev>
References: <51005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51005/commits/eae491cabb17855eceb11f13415f2da58449d85c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Mic92 <Mic92@users.noreply.github.com>
---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 81359a0ce8c1..40ff17aafa09 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2459,7 +2459,7 @@ addEnvHooks "$hostOffset" myBashFunction
        use it first add <literal>cntr</literal> to your
        <literal>environment.systemPackages</literal> on NixOS or alternatively to
        the root user on non-NixOS systems. Then in the package that is supposed
-       to be inspected, add <literal>cntr</literal> to
+       to be inspected, add <literal>breakpointHook</literal> to
        <literal>nativeBuildInputs</literal>.
 <programlisting>
          nativeBuildInputs = [ breakpointHook ];
