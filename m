From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: 1.0.1q -> 1.0.1r - Security fixes
Date: Sun, 31 Jan 2016 11:39:03 +0000
Message-ID: <12716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12716
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes : man-in-the-middle protection (Logjam)
- Fixes : CVE-2015-3197

Please see https://www.openssl.org/news/secadv/20160128.txt
for more info.

WARNING! THIS COMMIT WILL CAUSE A MASS REBUILD IN NIXOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12716
base-commit: 4160cd350c968342b3d9d4b57f11d656120d518f
