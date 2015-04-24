From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add jython
Date: Fri, 24 Apr 2015 09:47:03 +0000
Message-ID: <7534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7534
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jython 2.7-rc3 has been released a couple days ago

This works, but I haven't been able to get virtualenv running with it, but it should be compatible.
Maybe the builtin support for pip/setuptools requires the normal installation and not the standalone jar, in that case this package would need to be improved.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7534
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
