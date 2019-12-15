From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spamassassin: 3.4.2 -> 3.4.3
Date: Sun, 15 Dec 2019 19:55:23 +0000
Message-ID: <75710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75710
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two security issues have been fixed in this release:
  * CVE-2019-12420 for Multipart Denial of Service Vulnerability
  * CVE-2018-11805 for nefarious CF files can be configured to
    run system commands without any output or errors.

https://svn.apache.org/repos/asf/spamassassin/branches/3.4/build/announcements/3.4.3.txt

###### Things done

I only "compiled" the package locally since there are no tests that I could execute :/

###### Notify maintainers

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75710
base-commit: aa4a1b01d5180f9ceee99b16dd007672aa3f2dee
