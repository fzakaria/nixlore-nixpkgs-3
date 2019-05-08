From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added database from vim-awesome
Date: Wed, 08 May 2019 02:40:45 +0000
Message-ID: <61118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61118
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Database url: https://github.com/vim-awesome/vim-awesome/releases/download/v1.2/rethinkdb_dump_2016-04-14.tar.gz

I added this because I think vim awesome is a great list, they include plugins by using statistics from publicly available dotfiles on github. 

There are some repos which have duplicate names, e.g. `mileszs/ack.vim` and `tyok/ack.vim`. I am very new to nix so couldn't figure how this would be handled in the derivation generation but if this is going to be an issue then I can remove the duplicates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61118
base-commit: 4f49ae8259de109434e622045cc0ea4bb801bae0
