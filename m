From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] splix: 2.0.0 -> svn-r315
Date: Thu, 21 Jan 2016 23:06:54 +0000
Message-ID: <12532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12532
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The splix svn version is a couple of years ahead the latest release and supports some printers, that the release version doesn't. I implemented a boolean flag `config.splix.unstable`, to build the svn version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12532
base-commit: 5273dbf530a1149076cfd22c676b09c5f2627524
