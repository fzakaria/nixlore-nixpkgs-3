From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add fetch-bower to node-packages.json
Date: Sat, 14 Feb 2015 00:39:19 +0000
Message-ID: <6335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6335
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the `fetchbower` builder won't work. I guess nobody has used it before.

I do need someone to run `npm2nix` on this file and commit the results because git can't fetch anything on my machine. May be a Darwin specific problem.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6335
base-commit: 23e1b46f17eaf7bd087558c74dfcc07d0f42e9c2
