From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cromfs: build with gcc48
Date: Sat, 29 Aug 2015 04:01:12 +0000
Message-ID: <9512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9512
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc49` fails with an internal error on `i686-linux`: http://hydra.nixos.org/build/25154196/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9512
base-commit: c2de55e6f85071052e965c309cb5dd694bbed59d
