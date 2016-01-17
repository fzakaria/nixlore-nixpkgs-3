From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Refactor to use autoreconfHook where possible
Date: Sun, 17 Jan 2016 23:09:51 +0000
Message-ID: <12446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12446
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This refactors most occurrences of `autoreconf` or similar to use the autoreconfHook which is specifically designed for these use cases.

(targeted at staging because of a major rebuild, technically not a mass-rebuild, but quite a lot)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12446
base-commit: 85628148de308b96744986f44ef0d05807125082
