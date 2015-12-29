From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sometimes nix-env is slow and use a lot of memory ~500(RES).
Date: Tue, 29 Dec 2015 11:41:27 +0000
Message-ID: <12019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12019
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes some operations in the nix-env command use a lot of memory and it's slow.
For example: nix-env -qa '._keep._' uses about 500M of RES memory.
If I run again then it's executed fast.   

I did't meet such problem In the other package managers: apt-get, yum, equo.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12019
