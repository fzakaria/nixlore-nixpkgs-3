From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [RDY] protocol: module to application
Date: Mon, 12 Feb 2018 03:23:09 +0000
Message-ID: <34868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34868
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protocol really is a "buildPythonApplication" rather than a
buildPythonPackage".

###### Motivation for this change
I want to install it globally without having python globally available.

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34868
base-commit: 57062da954e96b713e5c1b889651baef195d828a
