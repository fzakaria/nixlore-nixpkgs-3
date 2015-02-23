From: "mancha1" <mancha1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unzip: fix for CVE-2014-9636 patch
Date: Mon, 23 Feb 2015 23:32:43 +0000
Message-ID: <6543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6543
X-GitHub-Login: mancha1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My initial patch for CVE-2014-9636 (added via issue #6128 and commit d50bfd751570f) had a small bug that could (under certain circumstances) cause unzip to report errors on well-formed extra fields. See this [link](http://seclists.org/oss-sec/2015/q1/513) for more details. My pull request fixes.

--mancha

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6543
