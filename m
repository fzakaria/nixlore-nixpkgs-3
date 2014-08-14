From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make ant-build (and thus junit) produce deterministic compilation outputs
Date: Thu, 14 Aug 2014 05:22:13 +0000
Message-ID: <3587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3587
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now canonicalize the jars it produces so that we produce byte-for-byte identical output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3587
base-commit: f65202666c3d7dafa1f451ddd09232feecdfb5ae
