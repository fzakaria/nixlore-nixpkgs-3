From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerabilities in ghostscript and imagemagick
Date: Wed, 22 Aug 2018 10:06:34 +0000
Message-ID: <45458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45458
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
According to this article, [VU#332928](https://www.kb.cert.org/vuls/id/332928),
ghostscript contains multiple -dSAFER sandbox bypass vulnerabilities.
This allows an attacker to access the local files from a manipulated PDF/PS file.

A work around is available https://github.com/NixOS/nixpkgs/pull/45457

### Steps to reproduce
See this article https://bugs.chromium.org/p/project-zero/issues/detail?id=1640

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45458
