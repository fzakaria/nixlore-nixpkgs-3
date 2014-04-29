From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tzdata: fix `posix` symlink
Date: Tue, 29 Apr 2014 14:02:11 +0000
Message-ID: <2445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2445
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zoneinfo-posix` is a symlink, so just moving it in breaks it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2445
base-commit: bfc524664af0bd48d86eadc621fe61916092d529
