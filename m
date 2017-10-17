From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs manual: remove reference to now defunct nixpkgs monitor
Date: Tue, 17 Oct 2017 15:19:14 +0000
Message-ID: <30514.patch.34d80d75fc4c@nixpkgs.nixlore.dev>
In-Reply-To: <30514@nixpkgs.nixlore.dev>
References: <30514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30514/commits/34d80d75fc4ccfe985feb88cac10f162940a109c
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/introduction.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/introduction.md b/doc/introduction.md
index 96a5571b4266..8b03221c64b1 100644
--- a/doc/introduction.md
+++ b/doc/introduction.md
@@ -48,6 +48,4 @@ The binaries are made available via a [binary cache](https://cache.nixos.org).
 
 The current Nix expressions of the channels are available in the
 [`nixpkgs-channels`](https://github.com/NixOS/nixpkgs-channels) repository,
-which has branches corresponding to the available channels. There is also the
-[Nixpkgs Monitor](http://monitor.nixos.org) which keeps track of updates
-and security vulnerabilities.
+which has branches corresponding to the available channels.
