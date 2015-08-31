From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-lucid: disable tests
Date: Mon, 31 Aug 2015 01:48:39 +0000
Message-ID: <9568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9568
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They buggily make assumptions about the order in which strings appear in a hash table and thereby fail on `i686-linux`. See http://hydra.nixos.org/build/25132604/log/raw and https://github.com/chrisdone/lucid/issues/25.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9568
base-commit: 8e26a55dc4e91b6590b6f616c0db1f22bef88b89
