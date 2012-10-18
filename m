From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qt: fix update to 4.8.3
Date: Thu, 18 Oct 2012 09:35:55 +0000
Message-ID: <161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appeared that Eelco DOSTRA already made an update for it.
Unfortunately, his update was not complete as the dlopen-gtkstyle patch didn't worked anymore.
This ommission can be explained by the fact there is (apparently) no usage of the gtkstyle qt option in nixpkgs.
Also, and because Nokia abandonned Qt, I changed the homepage to match the new url of Qt's open side (qt.digia.com is only for the commercial one).

First qt: update to 4.8.3 commit (already merged to master) : https://github.com/NixOS/nixpkgs/commit/bf1b2e9c2ec368b04328c298db546f547de0c582

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161
base-commit: fa7f30bf5e0a9f9518cb5db699fae4cda921b4da
