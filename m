From: "mvcisback" <mvcisback@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] More-itertools test uses python2 specific syntax.
Date: Tue, 17 Feb 2015 06:18:23 +0000
Message-ID: <6384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6384
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses tuple unpacking in argument which is no longer supported.
Only seems to happen during test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6384
base-commit: aeb0db3deff2276c0f6040b47ff1348c314351fc
