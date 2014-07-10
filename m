From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant: Patch is gone at URL.
Date: Thu, 10 Jul 2014 20:12:19 +0000
Message-ID: <3238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3238
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wpa supplicant fails to build because the a patch is referenced which can no longer be found at that url.

The following commit-specific URL works:
https://projects.archlinux.org/svntogit/packages.git/plain/repos/core-x86_64/0001-Revert-OpenSSL-Do-not-accept-SSL-Client-certificate-.patch?h=packages/wpa_supplicant&id=4800417fa5b754c2fb5e26930c8a87906d539754

Sorry for being too lazy to make a pull request ;)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3238
