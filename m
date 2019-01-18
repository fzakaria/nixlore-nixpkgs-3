From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/doc: bs=1000000 for dd args
Date: Fri, 18 Jan 2019 17:02:53 +0000
Message-ID: <54280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54280
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not all dd implementations take ‘bs=1m’. Better to just list it out
fully to reduce potential for problems.

Fixes #54181.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54280
base-commit: 6d022fb6cc60298834bdfc97f67d96b6c2fd5b26
