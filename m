From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix broken packges that do not build
Date: Thu, 02 Aug 2018 19:33:36 +0000
Message-ID: <44378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44378
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking fixes from master

###### Motivation for this change

Currently these packages do not build in 18.03 do to unreachable
patches and they are fixed in master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44378
base-commit: d0c868ec17c2cb2ca845f33fbfe381e9c7e55516
