From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jasper vulnerable to CVE-2014-8157 and CVE-2014-8158
Date: Tue, 03 Feb 2015 02:57:11 +0000
Message-ID: <6114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6114
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2014-8157
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2014-8158

Affects jasper 1.900.1 and earlier. RedHat often has patches available for this sort of thing.

"...allows remote attackers to cause a denial of service (crash) or possibly execute arbitrary code via a crafted JPEG 2000 image..."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6114
