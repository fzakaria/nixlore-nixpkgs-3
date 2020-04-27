From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] python.pkgs.grpcio: use system openssl, zlib, and c-ares
Date: Mon, 27 Apr 2020 23:26:47 +0000
Message-ID: <86154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86154
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports https://github.com/NixOS/nixpkgs/pull/85246 to avoid vendored grpcio dependencies.

(cherry picked from commit 849f26d61cb4fcacb74de3c4d907688b85624f4f)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86154
base-commit: 2faa76db27c4a8045d050d9b390dbb2249b0f3c0
