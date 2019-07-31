From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2019-9848: libreoffice
Date: Wed, 31 Jul 2019 18:20:38 +0000
Message-ID: <65684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65684
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://www.libreoffice.org/about-us/security/advisories/cve-2019-9848

Both `master` and `release-19.03` need to be updated to 6.2.5 as a potential fix. the `-fresh` variant appears to need bumping in `release-19.03` but not `master`.

cc @alyssais @dtzWill @7c6f434c @AluisioASG @royneary @tohl in case anyone is interested in tackling.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65684
