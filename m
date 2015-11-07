From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mousepad: fix the `Using the 'memory' GSettings backend` issue.
Date: Sat, 07 Nov 2015 17:17:36 +0000
Message-ID: <10867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10867
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It means that settings couldn't be saved. The issue appeared
since upgrade to nixos 15.09 and fall as part of #4415.

Tested on nixos.
-  No longer has a stderr when running the application.
-  Settings are effectively saved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10867
base-commit: b77502cea2435cb4ff0ae2723762d8d85db59be5
