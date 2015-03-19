From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "VLC wants a newer version of libdvdnav"
Date: Thu, 19 Mar 2015 12:20:05 +0000
Message-ID: <6896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6896
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#6886 because these changes break `mplayer`: http://hydra.cryp.to/build/635259/nixlog/1/raw.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6896
base-commit: 80d8d1fc276cd6a075b28e89f75f141bc6770b7f
