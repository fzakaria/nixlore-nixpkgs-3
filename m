From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] update todo
Date: Mon, 04 Jun 2018 22:57:12 +0000
Message-ID: <41467.patch.022238dca7c3@nixpkgs.nixlore.dev>
In-Reply-To: <41467@nixpkgs.nixlore.dev>
References: <41467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41467/commits/022238dca7c33867ed6f3196759925936f12f3a4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 zncTodo.org | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/zncTodo.org b/zncTodo.org
index 3ea55c10fbe2..48bd0c2d8bc0 100644
--- a/zncTodo.org
+++ b/zncTodo.org
@@ -3,8 +3,7 @@
 - znc modules: make them declare which type they are (combination of global/user/network) then use that info to check whether the settings are valid. Automatically add them to the znc modules when they are used somewhere. No more stringly types module adding (the current modules already declare their name already which is nice).
 - Maybe change the type of the semantic config file to something that checks for more properties and adds some convenience functions. E.g. with the current semantic config you have to specify the server as a string of servername, optional "+" if ssl, the server port and the password. Could be made into an option set with these properties instead.
 - Does lower/upper case config work?
-- Add warnings and assertions that do some checks on the semantic config. Such as a warning when no listeners are configured, assertion that a pass block is defined for each user.
-
+- Can't do much because stuff might be set in extraConfig: Add warnings and assertions that do some checks on the semantic config. Such as a warning when no listeners are configured, assertion that a pass block is defined for each user.
 
 More advanced stuff:
 - Generate module configs, which can currently only be set at runtime through an irc client. These module configs are pretty much just key value pairs, but each module would have to specify its options. And options can be globally, per network or per user.
