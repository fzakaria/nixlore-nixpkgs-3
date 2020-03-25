From: "brcha" <brcha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable GoogleDrive support in LibreOffice
Date: Wed, 25 Mar 2020 23:57:06 +0000
Message-ID: <83388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83388
X-GitHub-Login: brcha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

LibreOffice has support for accessing Google Drive (since 5.2 or 5.3). But, one must setup a Google API key (see http://www.chromium.org/developers/how-tos/api-keys) and add them as parameters to the configure through --with-gdrive-client-{id,secret}= options.

For reference, here's how that is solved on Arch: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/libreoffice-fresh and Gentoo: https://gitweb.gentoo.org/repo/gentoo.git/tree/app-office/libreoffice/libreoffice-6.3.4.2-r1.ebuild

**Metadata**

* homepage URL: https://www.libreoffice.org/
* source URL: https://donate.libreoffice.org/home/dl/src/6.3.3/all/libreoffice-6.3.3.2.tar.xz?idx=1
* license: MPLv2.0 (secondary license GPL, LGPLv3+ or Apache License 2.0)[9]
* platforms: all

cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83388
