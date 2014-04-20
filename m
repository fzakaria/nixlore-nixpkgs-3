From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbound: updated nixos service from Upstart to systemd.
Date: Sun, 20 Apr 2014 01:42:48 +0000
Message-ID: <2325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2325
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was also an error in a configuration default that would bind unbound to "127.0.0.0" instead of "127.0.0.1".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2325
base-commit: b614ea22d459a34ed6163ab5d94ae6cd28ee2016
