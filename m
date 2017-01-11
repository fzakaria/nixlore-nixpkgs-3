From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust: make rust beta and nightly be build by hydra
Date: Wed, 11 Jan 2017 12:34:58 +0000
Message-ID: <21804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21804
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Building rust nightly requires rustBeta.
Both of which take 1.5 hours to compile.
This includes them into hydra builds so we don't waste peoples time too much.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21804
base-commit: 8e2a4e09486965001f938f3a37f6a9aaeb875ec6
