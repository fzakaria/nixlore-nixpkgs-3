From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scilab is outdated and fails to build
Date: Mon, 13 Jun 2016 13:54:41 +0000
Message-ID: <16209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16209
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The scilab package in nixpkgs is outdated (4.1.2 instead of 5.5.2). The old package fails to build. I have tried to update the package, but java seems to now be a required dependency. In particular, scilab now needs jogl, which I have been unable to create a derivation for.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16209
