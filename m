From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zotero: 4.0.26 -> 4.0.28.8
Date: Thu, 31 Dec 2015 12:20:20 +0000
Message-ID: <12049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12049
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version was too old for the current version of firefox and
syncing failed with an error: "req.sendAsBinary is not a function". This
new version solves this.

See https://forums.zotero.org/discussion/48500/bug-with-firefox-plugin/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12049
base-commit: b9bfedd64dbf4bebf4eba8a5fbb2df3857f11779
