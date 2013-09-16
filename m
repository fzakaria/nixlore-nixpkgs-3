From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] expect: fix build on freebsd
Date: Mon, 16 Sep 2013 23:38:10 +0000
Message-ID: <981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/981
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if this will resolve any of the builds that are failing on hydra, but I couldn't get `expect` to build on FreeBSD 9.1 (x86_64). It was a simple library naming problem.

If anyone wants me to try building something that depends on `expect`, let me know.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/981
base-commit: 1d8a998c691bc8df2409b21e04e7956ba741e076
