From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk+ vulnerabilities
Date: Tue, 29 Dec 2015 14:45:01 +0000
Message-ID: <12023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of our packages currently depend on webkitgtk-2.4 that [seems to suffer](http://webkitgtk.org/security/WSA-2015-0002.html) from many vulnerabilities. We do have webkitgtk-2.10 but it isn't used too much. (Many CVEs claim everything before 2.10.0 is vulnerable &ndash; that came out in September and our latest 2.4.x came out in May.)

GNOME3 is among major dependants /cc @lethalman, and also several standalone web browsers. Migrating from 2.4 might be lots of work (and unsuitable for 15.09 anyway), so I assume we need to find patches to fixup 2.4.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12023
