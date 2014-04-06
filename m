From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cjdns: bump
Date: Sun, 06 Apr 2014 01:14:25 +0000
Message-ID: <2141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build system is now nodejs based
new nixos module to start cjdns

I'd like to build the config with nix, but its read from stdin, marshaled in JSON, and contains keys that must be protected from reading.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2141
base-commit: 1ccb3c07316084983a34507e8324df1a5c4c4bd4
