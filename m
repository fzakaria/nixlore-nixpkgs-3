From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodejs/new: pg, connect, sjcl, ng-di, request, socket.io, bluebird, sodium, vhost
Date: Thu, 25 Sep 2014 14:52:24 +0000
Message-ID: <4271.patch.03fb0f9b8461@nixpkgs.nixlore.dev>
In-Reply-To: <4271@nixpkgs.nixlore.dev>
References: <4271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4271/commits/03fb0f9b8461fd5ce2bbec05a348dfeef75f7293
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/node-packages.json | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/node-packages.json b/pkgs/top-level/node-packages.json
index f4ce379d76e3..c8be56fccd6c 100644
--- a/pkgs/top-level/node-packages.json
+++ b/pkgs/top-level/node-packages.json
@@ -126,4 +126,13 @@
 , "shelljs"
 , "typescript"
 , "git-run"
+, "pg"
+, "connect"
+, "sjcl"
+, "ng-di"
+, "request"
+, "socket.io"
+, "bluebird"
+, "sodium"
+, "vhost"
 ]
