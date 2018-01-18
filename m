From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Move packageSourceOverrides to haskellLib
Date: Thu, 18 Jan 2018 23:24:54 +0000
Message-ID: <34030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34030
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just moving a library function. I was doing some work with custom package sets and found myself wanting this in the stages before having the package set constructed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34030
base-commit: d45b33fbaaf5cc57a5c165b8d4043877eca1f335
