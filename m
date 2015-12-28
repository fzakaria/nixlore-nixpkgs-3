From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spotify: Use specific openssl version
Date: Mon, 28 Dec 2015 21:55:59 +0000
Message-ID: <12007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12007
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spotify needs an ABI compatible libssl as it is a binary.
Only changes things if openssl is aliased to another libssl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12007
base-commit: 97a40f6de67ea64d93c8a1b30daede3c22026f88
