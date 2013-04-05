From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/25] new tg branch experimental/ati
Date: Fri, 05 Apr 2013 18:24:38 +0000
Message-ID: <450.patch.58212a78cfeb@nixpkgs.nixlore.dev>
In-Reply-To: <450@nixpkgs.nixlore.dev>
References: <450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450/commits/58212a78cfeb6e9f5cec827771668382a02433b9
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .topdeps | 1 +
 .topmsg  | 4 ++++
 2 files changed, 5 insertions(+)
 create mode 100644 .topdeps
 create mode 100644 .topmsg

diff --git a/.topdeps b/.topdeps
new file mode 100644
index 000000000000..1f7391f92b6a
--- /dev/null
+++ b/.topdeps
@@ -0,0 +1 @@
+master
diff --git a/.topmsg b/.topmsg
new file mode 100644
index 000000000000..9ed13ed03ffc
--- /dev/null
+++ b/.topmsg
@@ -0,0 +1,4 @@
+From: Marc Weber <marco-oweber@gmx.de>
+Subject: [PATCH] experimental/ati
+
+ati-proprietary patches
