From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gitlab: fix docs
Date: Fri, 07 Oct 2016 08:53:34 +0000
Message-ID: <19319.patch.b0a43b31f61a@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/b0a43b31f61a0ea0847321c4469cb67c1e857b1b
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.xml b/nixos/modules/services/misc/gitlab.xml
index 43836ef5fce6..f9636f8e1278 100644
--- a/nixos/modules/services/misc/gitlab.xml
+++ b/nixos/modules/services/misc/gitlab.xml
@@ -80,7 +80,7 @@ services.gitlab = {
 </para>
 
 <para>If you're setting up a new Gitlab instance, generate new secrets. You
-for instance use <literal>tr -dc A-Za-z0-9 < /dev/urandom | head -c 128</literal>
+for instance use <literal>tr -dc A-Za-z0-9 &lt; /dev/urandom | head -c 128</literal>
 to generate a new secret. Gitlab encrypts sensitive data stored in the database.
 If you're restoring an existing Gitlab instance, you must specify the secrets
 secret from <literal>config/secrets.yml</literal> located in your Gitlab state
