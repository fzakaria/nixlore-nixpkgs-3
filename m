From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade polkit
Date: Mon, 30 Sep 2013 11:47:46 +0000
Message-ID: <1027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1027
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polkit needs to be upgraded because the current version is vulnerable, see 

http://www.securelist.com/en/advisories/54875

Other packages may need to be updated as well since the fix changes the polkit API. I've already updated systemd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1027
