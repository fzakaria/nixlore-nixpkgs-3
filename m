From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boolstuff: fix archive hash to make boolstuff build
Date: Fri, 01 Jan 2016 21:35:26 +0000
Message-ID: <12074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12074
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build fails because of invalid hashes, this fixes it.
I contacted the owner of the webserver to fix the problem on his side too

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12074
base-commit: 8924e770ca41e2333bf440f143e38664bab6ad42
