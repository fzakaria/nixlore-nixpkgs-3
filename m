From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libarchive (cpio) directory traversal vulnerability
Date: Sat, 14 Mar 2015 04:06:16 +0000
Message-ID: <6799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6799
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed at https://github.com/libarchive/libarchive/commit/59357157706d47c365b2227739e17daba3607526 according to a [comment](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=778266#12) on the Debian bug report.

I'm not sure if it has a CVE number; maybe the oss-security discussion linked to from the Debian bug has more info.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6799
