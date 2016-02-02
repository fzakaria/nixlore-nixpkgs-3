From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Libxml2 pkgconfig
Date: Tue, 02 Feb 2016 11:45:07 +0000
Message-ID: <12766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12766
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages try to check pkg-config for libxml2 explicitly which currently breaks.

(fixes nokogiri finding libxml with bundler or gem)

Base is staging as I reckon this will be a rather major rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12766
base-commit: 53e0f8b1cdf36574bfede6e62e2ac2739c3ef804
