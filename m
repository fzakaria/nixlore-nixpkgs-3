From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ms-python.python: fails to build as file not hosted
Date: Wed, 08 Jan 2020 21:56:21 +0000
Message-ID: <77341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77341
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unfortunately, python language server 0.4.24 is no longer hosted so curl fails. The quick fix is to use 0.4.71 instead.

Although I wonder if we can use https://github.com/Microsoft/python-language-server instead for greater stability? Not clear how to map version numbers, though. The contributing guide shows how to use GitHub checkout instead.

@jraygauthier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77341
