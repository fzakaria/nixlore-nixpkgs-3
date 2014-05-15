From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos cannot be installed because whois 5.1.1 no longer exists
Date: Thu, 15 May 2014 08:07:31 +0000
Message-ID: <2652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2652
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a `nixos-install`, It keeps telling me that this package is returning a 404:

http://ftp.debian.org/debian/pool/main/w/whois/whois_5.1.1.tar.xz

The package doesn't exist of course, but apparently a dependency for liberation-fonts, mkpasswd, password-file, nixos.

I'm on the 14.04.187.9bb943b

Perhaps one of the package dependencies need to be updated?

Not sure if this the right place to report it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2652
