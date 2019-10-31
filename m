From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gitlab: 12.4.0 -> 12.4.1
Date: Thu, 31 Oct 2019 23:31:16 +0000
Message-ID: <72395.patch.ac86816312e4@nixpkgs.nixlore.dev>
In-Reply-To: <72395@nixpkgs.nixlore.dev>
References: <72395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72395/commits/ac86816312e49f2ab2c52e364b9fe0d0e3f82d20
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2e8417b52a00abd939370c75d97176a76e517d1f)
---
 pkgs/applications/version-management/gitlab/data.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/gitlab/data.json b/pkgs/applications/version-management/gitlab/data.json
index e78643fecc98..a0e62271373a 100644
--- a/pkgs/applications/version-management/gitlab/data.json
+++ b/pkgs/applications/version-management/gitlab/data.json
@@ -1,9 +1,9 @@
 {
-  "version": "12.4.0",
-  "repo_hash": "0z2jykjv9sa4akq2qd4bl5ngqk3gpy2xfhxmcbd4d61w6l2jw00f",
+  "version": "12.4.1",
+  "repo_hash": "0dmb8ds6c5paxg35nricaywfhsgmp5rr46kk21hy2hsddgwkyb4k",
   "owner": "gitlab-org",
   "repo": "gitlab",
-  "rev": "v12.4.0-ee",
+  "rev": "v12.4.1-ee",
   "passthru": {
     "GITALY_SERVER_VERSION": "1.67.0",
     "GITLAB_PAGES_VERSION": "1.11.0",
