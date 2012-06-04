From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Compile glibc without -fstack-protector.
Date: Mon, 04 Jun 2012 17:58:05 +0000
Message-ID: <1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least until NixOS fully supports -fstack-protector it's better to turn it off
at the moment, as previous successful builds didn't include it either.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1
base-commit: 27bef25b17953d9749d50b6917d712172ab8e6ea
