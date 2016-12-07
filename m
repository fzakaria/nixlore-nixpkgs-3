From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing libunwind.h on darwin
Date: Wed, 07 Dec 2016 18:10:52 +0000
Message-ID: <20977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20977
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On darwin, package `libunwind` does not provide the file `include/libunwind.h`.

git bissection lead me to commits e6ea302c47c58c2ad525263305853b03739df34d and 28a0da5edc23b8af5396f1725a05965a81ab3513

cc @copumpkin 

## Technical details

* System: macosx 10.11.6
* Nix version: 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20977
