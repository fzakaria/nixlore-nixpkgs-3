From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/reviewing-contributions: fix build error
Date: Tue, 20 Nov 2018 02:48:41 +0000
Message-ID: <50820.patch.6b1d3dc590bc@nixpkgs.nixlore.dev>
In-Reply-To: <50820@nixpkgs.nixlore.dev>
References: <50820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50820/commits/6b1d3dc590bc3f49d4bc246538482858a3d650d8
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression from #50674. Section IDs cannot contain spaces.
---
 doc/reviewing-contributions.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/reviewing-contributions.xml b/doc/reviewing-contributions.xml
index 0bf3dc9e9f80..5618567e3852 100644
--- a/doc/reviewing-contributions.xml
+++ b/doc/reviewing-contributions.xml
@@ -583,7 +583,7 @@ $ nix-shell -p nox --run "nox-review -k pr PRNUMBER"
    pull requests fitting this category.
   </para>
  </section>
- <section xml:id="reviewing-contributions--merging-pull requests">
+ <section xml:id="reviewing-contributions--merging-pull-requests">
   <title>Merging pull requests</title>
 
   <para>
