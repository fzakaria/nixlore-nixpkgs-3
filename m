From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Sort the maintainer-list
Date: Wed, 15 Jan 2020 19:08:43 +0000
Message-ID: <77784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77784
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer-list has a comment about keeping it sorted. Sadly, it still got unsorted.
I have sorted it using `nix eval '(import <nixpkgs/maintainers/maintainer-list.nix>)' | nixfmt`, so that we can all sleep soundly again.

cc: @grahamc

TODO: investigate impact on maintainer scripts running git blame on this list.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77784
base-commit: c1151c1f88d104e4de9c747461d344b0a566c1ee
