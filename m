From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krb5: Update to 12.2.2. (Please test before merging.)
Date: Wed, 17 Sep 2014 06:13:01 +0000
Message-ID: <4123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4123
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the first think about kerberos, but it compiles and doesn't seem to break things that don't involve kerberos.  Someone who uses kerberos should probably test this before it gets merged.  (I'm just putting it here because I like fixing security vulnerabilities on my own system.)

Fixes security vulnerabilities CVE-2014-4341, CVE-2014-4342,
CVE-2014-4343, CVE-2014-4344 and CVE-2014-4345.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4123
base-commit: 44ca1a7f573b06a6089c0882120f7f1e6eae19e3
