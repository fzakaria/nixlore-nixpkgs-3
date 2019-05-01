From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] manual: link to package-specific development notes from user notes
Date: Wed, 01 May 2019 22:36:37 +0000
Message-ID: <60682.patch.11c2cf924371@nixpkgs.nixlore.dev>
In-Reply-To: <60682@nixpkgs.nixlore.dev>
References: <60682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60682/commits/11c2cf9243714b3962bb3a1ffb36de40d140686f
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/package-specific-user-notes.xml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/package-specific-user-notes.xml b/doc/package-specific-user-notes.xml
index e85b486e0ffb..74f4705d9227 100644
--- a/doc/package-specific-user-notes.xml
+++ b/doc/package-specific-user-notes.xml
@@ -5,6 +5,10 @@
          that apply to specific packages and should
          answer some of the frequently asked questions
          related to Nixpkgs use.
+
+  Some useful information related to package use 
+  can be found in <link linkend="chap-package-notes">package-specific development notes</link>.
+
  </para>
  <section xml:id="opengl">
   <title>OpenGL</title>
