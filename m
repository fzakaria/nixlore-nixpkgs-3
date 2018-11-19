From: "Andrei Lapshin" <321946+alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in nixpkgs manual
Date: Mon, 19 Nov 2018 06:09:32 +0000
Message-ID: <50676.patch.e198f9e42fb3@nixpkgs.nixlore.dev>
In-Reply-To: <50676@nixpkgs.nixlore.dev>
References: <50676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50676/commits/e198f9e42fb3303094f85fe1b7d982442f0016d2
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/stdenv.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/stdenv.xml b/doc/stdenv.xml
index d27adc0de5a6..9ed9a448c614 100644
--- a/doc/stdenv.xml
+++ b/doc/stdenv.xml
@@ -263,7 +263,7 @@ genericBuild
    corresponding sort so that the platform rules still line up. The exact rules
    for dependency propagation can be given by assigning each sort of dependency
    two integers based one how it's host and target platforms are offset from
-   the depending derivation's platforms. Those offsets are given are given
+   the depending derivation's platforms. Those offsets are given
    below in the descriptions of each dependency list attribute.
    Algorithmically, we traverse propagated inputs, accumulating every
    propagated dep's propagated deps and adjusting them to account for the
