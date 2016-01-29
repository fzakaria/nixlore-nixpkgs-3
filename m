From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: security update 1.0.2e -> 1.0.2f
Date: Fri, 29 Jan 2016 19:43:13 +0000
Message-ID: <12680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12680
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also update 1.0.1q -> 1.0.1r

Built and tested the 1.0.2 version on my system, built but did not test 1.0.1.

Addresses [this OpenSSL Security Advisory](https://www.openssl.org/news/secadv/20160128.txt) with associated CVEs CVE-2016-0701, CVE-2015-3197, and CVE-2015-4000

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12680
base-commit: 48a5bb703d5eace1a30ee4d8daca999389d0ddb9
