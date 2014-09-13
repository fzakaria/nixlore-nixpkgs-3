From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Zed and nodewebkit
Date: Sat, 13 Sep 2014 08:11:30 +0000
Message-ID: <4059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4059
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- upgrade Zed to 0.13
- move nodewebkit patchelf code from Zed to node-webkit (so that nodewebkit can be used as standalone)
- node-webkit change download url because currently can not be downloaded or built for that matter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4059
base-commit: e0eb4c5bc5ad3438555a7507bbb0766aa3e08f44
