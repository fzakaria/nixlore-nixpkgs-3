From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable network-transport-tcp tests, since it should depend on network-t...
Date: Sat, 21 Jun 2014 10:01:48 +0000
Message-ID: <3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3032
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...ransport-tests-0.2.0.0 which is not released yet.

Also networkTransportTcp depends on network < 2.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3032
base-commit: bfe77718d491cd54948cd1fa27f40cbd7b589083
