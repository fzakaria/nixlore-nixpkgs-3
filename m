From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Reduce load time of emacsWithPackages
Date: Sun, 31 Jan 2016 23:28:01 +0000
Message-ID: <12738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12738
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't gotten any feedback whatsoever on my proposed solution for #12478, so I am just going to merge it. It will improve the load time of `emacsWithPackages`. My own experiments yielded only a small improvement, but I can't reproduce the bug to begin with. For all the wailing about this issue on Twitter and IRC, there sure wasn't a lot of interest in getting it fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12738
base-commit: 35ca5a98ba50c66678f5427d941b43869192c7d2
