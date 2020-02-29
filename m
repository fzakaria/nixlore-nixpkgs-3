From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: riot-web conf override broken
Date: Sat, 29 Feb 2020 23:37:31 +0000
Message-ID: <81416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81416
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since f18d4e36a9f0fb9615f261e361a5a020aa956fe7 overriding `riot-web` with a string is no longer possible as it expects an attrset now.

**To Reproduce**
Steps to reproduce the behavior:

have `pkgs.riot-web.override { conf = ''{ "foo": "bar" }'' };` in a config

**Expected behavior**
overriding with strings is still possible

@pacien

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81416
