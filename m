From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2013-7439: some packages containing copied code might be vulnerable
Date: Thu, 16 Apr 2015 06:57:39 +0000
Message-ID: <7408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7408
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[freedesktop bug](https://bugs.freedesktop.org/show_bug.cgi?id=56508)
[oss-security e-mail](http://www.openwall.com/lists/oss-security/2015/04/08/4)

The bug is in a C macro, so replaceDependencies magic won't work for direct dependencies.

(I applied the mass-rebuild label. Let me know if it's intended only for pull requests.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7408
