From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ati-driver: Update to 4.12
Date: Wed, 10 Dec 2014 21:08:54 +0000
Message-ID: <5286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5286
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a HD 7850 on a x86_64 system with the following kernels:
- 3.12
- 3.14
- 3.16
- 3.17
- 3.18

glxgears and minecraft works. The gentoo patch is no longer required. However, to support 3.17 (and 3.18) I added a small patch from arch linux.

see also #5266

@iElectric I think this should also be merged into 14.12 release branch, right?
cc @MarcWeber @offlinehacker

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5286
base-commit: 9768adaf1e91e223bf4f3b1a107463c758dff1c8
