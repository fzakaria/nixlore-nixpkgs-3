From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wait for filesystem before starting btsync; bump to new package version
Date: Thu, 23 Apr 2015 12:56:49 +0000
Message-ID: <7523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7523
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If btsync starts before it's home dir is mounted, it will generate a new system ID and forget everything.

Also bump the version of btsync2 in use to the latest version (including the new change to canonical urls)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7523
base-commit: 4887f44d025d8d8d966710c1d5f07a1d77abfc9e
