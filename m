From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/mattermost: fix create role
Date: Fri, 01 Sep 2017 21:32:24 +0000
Message-ID: <28874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28874
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgresql create role no longer supports NOCREATEUSER option. See
https://www.postgresql.org/docs/9.6/static/release-9-6.html for
details.

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28874
base-commit: cc44675dfc1d4482a85d4cb2c7eab970091c0047
