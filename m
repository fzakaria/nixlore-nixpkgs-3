From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Updates for libvirt and friends
Date: Wed, 18 Feb 2015 03:06:34 +0000
Message-ID: <6416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6416
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvirt updates potentially fix security issues: [CVE-2014-7823](http://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2014-7823) [CVE-2015-0236](http://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2015-0236)

I performed limited testing using virtmanager. My windows vm runs fine and I couldn't see any obvious regressions from the previous version. It would be good if others could test their vm setups before this merged.

Also marked pythonPackages.libvirt for python 2 only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6416
base-commit: c0db1fec7c106196a5fdac66a383ccdfcd01b918
