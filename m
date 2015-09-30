From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openfire: Fix JVM test
Date: Wed, 30 Sep 2015 15:42:06 +0000
Message-ID: <10154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10154
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The openfire expression deletes an `=` symbol in the openfire launch script, thereby breaking it.  This PR fixes it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10154
base-commit: ccd3e52b604730e37d06a0434ff91db57e8eb8b4
