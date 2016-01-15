From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add options to use new libstdc++ on Steam
Date: Fri, 15 Jan 2016 12:03:47 +0000
Message-ID: <12404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12404
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @pstn for testing my flurry of possible solutions. This should give somewhat usable Steam to people who need newer `libstdc++` (such as open-source Radeon driver users).

To get it, use `(steamPackages.override { newLibcpp = true; }).steam-chrootenv`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12404
base-commit: 514a7f9e2e11097c97fc8f4aac502f342d22c9be
