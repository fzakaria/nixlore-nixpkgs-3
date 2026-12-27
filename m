From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/doc: stop marking Userborn as experimental
Date: Sun, 27 Dec 2026 23:59:13 +0000
Message-ID: <608279.patch.a9d0378c93c2@nixpkgs.nixlore.dev>
In-Reply-To: <608279@nixpkgs.nixlore.dev>
References: <608279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608279/commits/a9d0378c93c2e3aad90c0a911cf1fa77a263f510
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Userborn has not been experimental for a while.
---
 nixos/doc/manual/configuration/user-mgmt.chapter.md | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
index 0a3c952fc5cf..613f4f7ca404 100644
--- a/nixos/doc/manual/configuration/user-mgmt.chapter.md
+++ b/nixos/doc/manual/configuration/user-mgmt.chapter.md
@@ -115,10 +115,6 @@ The primary benefit of this is to remove a dependency on perl.
 
 ## Manage users and groups with `userborn` {#sec-userborn}
 
-::: {.note}
-This is experimental.
-:::
-
 Like systemd-sysusers, Userborn doesn't depend on Perl but offers some more
 advantages over systemd-sysusers:
 
