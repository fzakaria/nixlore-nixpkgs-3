From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapCC should use buildPackages
Date: Tue, 26 Jun 2018 02:48:59 +0000
Message-ID: <42601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42601
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently we don't have good support for cross compiling when we use wrapCC. We should ensure that buildPackages is always used correctly here.

/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42601
