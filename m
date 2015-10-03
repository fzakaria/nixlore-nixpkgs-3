From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Consul Startup Dependency
Date: Sat, 03 Oct 2015 04:43:12 +0000
Message-ID: <10192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10192
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consul depends on some devices provided by udev. Without this, consul would start and then exit ~10% of the time in certain environments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10192
base-commit: 3a658f4c41d9e30c31d366f2388c69181e8cb3d1
