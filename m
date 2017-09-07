From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.5-pyscard fails to build
Date: Thu, 07 Sep 2017 20:47:09 +0000
Message-ID: <29092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29092
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python3.5-pyscard won't build on my NixOS system with error `ImportError: Failed to import test module: test_support` (python2.7-pyscard builds fine).

### Steps to reproduce

`$ nix-env -i python3.5-pyscard`

Output: https://gist.github.com/shosti/aa476f7e9cdb8b4546562a5459cc92ac

## Technical details

* System: 17.03.1807.1360efeac6 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.03.1807.1360efeac6
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29092
