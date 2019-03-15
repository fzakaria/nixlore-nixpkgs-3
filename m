From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add word `debug(ging)` to breakpointHook description for discoverability
Date: Fri, 15 Mar 2019 18:34:27 +0000
Message-ID: <57713.patch.01e34d6b60e1@nixpkgs.nixlore.dev>
In-Reply-To: <57713@nixpkgs.nixlore.dev>
References: <57713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57713/commits/01e34d6b60e1b34b64398578c7bad72a2ca68132
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index 68a3282d7d68..a3990dec052f 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -2633,7 +2633,8 @@ addEnvHooks "$hostOffset" myBashFunction
        happens. It prevents nix from cleaning up the build environment
        immediately and allows the user to attach to a build environment using
        the <command>cntr</command> command. Upon build error it will print
-       instructions on how to use <command>cntr</command>. Installing cntr and
+       instructions on how to use <command>cntr</command>, which can be used
+       to enter the environment for debugging. Installing cntr and
        running the command will provide shell access to the build sandbox of
        failed build. At <filename>/var/lib/cntr</filename> the sandboxed
        filesystem is mounted. All commands and files of the system are still
