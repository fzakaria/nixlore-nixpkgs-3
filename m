From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Mark Python 2.6 broken since it is not receiving security updates
Date: Sun, 12 Jul 2015 04:29:40 +0000
Message-ID: <8757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8757
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion at https://github.com/NixOS/nixpkgs/pull/8733. This is gentler than removing the package, since people who want to take the risk can revert this commit on their local branch (hopefully, the standard override mechanism works too).

I believe there exist Python vulnerabilities (such as [CVE-2014-1912](http://www.cvedetails.com/cve/CVE-2014-1912/) to pick a random example) that were never fixed for Python 2.6.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8757
base-commit: 0245b287965c821f7ddf92bc230996850a492e3b
