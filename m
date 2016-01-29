From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 11:44:18 +0000
Message-ID: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/12648. Also should generally improve startup times, I think. Note that when using fonts like `noto-fonts-cjk` the build time would be somewhat long -- that's expected (better than having all applications rebuild this in memory on every start!).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12668
base-commit: 4ee173e0114b13371d3def8dee2293e75c5c0499
