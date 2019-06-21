From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add NodeJS v10 to nixos-small channel
Date: Fri, 21 Jun 2019 08:59:16 +0000
Message-ID: <63605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63605
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v10 is the LTS but it is a breaking change to make it the default on 18.03 so it would be good to add it as build.

This will increase the build time and closure size of nixos-small, but it would be useful for at least my servers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63605
base-commit: 28a84599249cf5994b4c563fdc057bfa0ec755f2
