From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-buffer: make eshell-path-env be inherited
Date: Thu, 15 Feb 2018 23:32:21 +0000
Message-ID: <35022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35022
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Does this seem like a good idea?

eshell-path-env won't be inherited otherwise leading to lots of 'command not found' errors.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35022
base-commit: b98a3f247abe94ecdd96719df1a3e5dfc9ebf25a
