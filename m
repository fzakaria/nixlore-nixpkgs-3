From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove nodejs-6_x which is about to enter EOL
Date: Thu, 04 Apr 2019 17:15:17 +0000
Message-ID: <58976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58976
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

nodejs 6.x is entering EOL soon, so we should get rid of it - Fixes #58953

###### Things done

- Remove nodejs-6_x
- Set nodejs / nodejs-slim to nodejs-8_x / nodejs-slim-8_x
- Re-generate node2nix generated files using nodejs-8_x instead

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58976
base-commit: 10c53e25dfe854dbe06ecac0f263e97896a27388
