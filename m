From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jq: make sure libjq is in library search path
Date: Wed, 13 Aug 2014 12:35:07 +0000
Message-ID: <3566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3566
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes runtime error:

jq: error while loading shared libraries: libjq.so.1:
cannot open shared object file: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3566
base-commit: e4752d7877e4adcca25ca6228f1d36b58a83e8a5
