From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] init: meterbridge 0.9.2
Date: Mon, 12 Oct 2015 19:54:57 +0000
Message-ID: <10360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10360
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Website: http://plugin.org.uk/meterbridge/
The source is a bit outdated (even if it's the latest version) so compiling encounter this bug:
https://bbs.archlinux.org/viewtopic.php?id=81533

I added the following patch: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=287641
that fixes the compilation problem

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10360
base-commit: 60dd8f367afcd50a1e8c07a080ad534e417e0ec7
