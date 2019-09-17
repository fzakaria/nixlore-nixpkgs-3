From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tarsnap: fix license to mark as unfree
Date: Tue, 17 Sep 2019 23:12:52 +0000
Message-ID: <68992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

tarsnap has always been unfree, but this wasn't expressed properly, so it wouldn't be caught by `allowUnfree = false`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68992
base-commit: 9566ec034b9515ba2487d3625664109b59ca46f1
