From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenJDK 7 out of date (probably vulnerable), references a vulnerable version of cups
Date: Thu, 16 Apr 2015 06:01:18 +0000
Message-ID: <7407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7407
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master is at 7u65; JDK vulnerabilities are constantly being fixed (e.g. [CVE-2014-6658](https://security-tracker.debian.org/tracker/CVE-2014-6558)).

Also, the expression includes the URL for the Cups 1.5.4 source, which itself might be a security issue.

(Darwin version of this issue: https://github.com/NixOS/nixpkgs/issues/1617)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7407
