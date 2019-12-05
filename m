From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/borgbackup: add option to make systemd timer persistent
Date: Thu, 05 Dec 2019 18:47:18 +0000
Message-ID: <75056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75056
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the systemd-timer option `Persisten=true` guarantees the backup if it missed a run due to the machine being off.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75056
base-commit: 81b0a20dfaa4a91b4951f037a6b577f90d8339f0
