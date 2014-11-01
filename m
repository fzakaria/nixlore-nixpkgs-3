From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel security: set nx bit on module ro segments.
Date: Sat, 01 Nov 2014 00:15:06 +0000
Message-ID: <4757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4757
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a config setting I saw that Ubuntu uses 

https://wiki.ubuntu.com/Security/Features#module-ronx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4757
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
