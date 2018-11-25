From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update doc/stdenv.xml
Date: Sun, 25 Nov 2018 01:51:20 +0000
Message-ID: <51005.patch.eecfccf31725@nixpkgs.nixlore.dev>
In-Reply-To: <51005@nixpkgs.nixlore.dev>
References: <51005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51005/commits/eecfccf3172578c8cfbcd975206cbfd357fdbca1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Mic92 <Mic92@users.noreply.github.com>
---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index d7250378ff43..d650c93a15c3 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2457,7 +2457,7 @@ addEnvHooks "$hostOffset" myBashFunction
        be not the case when remote builders are enabled.
        <command>cntr</command> is only supported on Linux-based platforms. To
        use it first add <literal>cntr</literal> to your
-       <literal>environment.systemPackaes</literal> on NixOS or alternativly to
+       <literal>environment.systemPackages</literal> on NixOS or alternatively to
        the root user on non-nixos systems. Then in the package that is supposed
        to be inspected, add <literal>cntr</literal> to
        <literal>nativeBuildInputs</literal>.
