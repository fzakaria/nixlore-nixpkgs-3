From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add fetchurl mirrors for OpenBSD
Date: Sat, 03 Jan 2015 17:39:54 +0000
Message-ID: <5551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5551
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes source URLs for openssh and libressl accordingly.

This was done because `ftp.nluug.nl` is currently offline and the source tarball of `openssh` couldn't be fetched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5551
base-commit: c08a49bffc6cc4acf3dcde6072e1c21104a9c69d
