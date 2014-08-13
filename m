From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Get rid of bootstrap-tools dependency from xz (and therefore stdenv)
Date: Wed, 13 Aug 2014 22:21:19 +0000
Message-ID: <3574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3574
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0769fc5b77eb76c6a794187f173c48f912fc837c broke this by setting CONFIG_SHELL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3574
base-commit: a431a96df9727752b50ae23125855d4569b92207
