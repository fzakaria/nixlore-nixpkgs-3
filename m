From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testdisk/photorec packaged twice
Date: Mon, 02 Sep 2019 15:43:48 +0000
Message-ID: <67953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67953
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we have testdisk/photorec packaged twice.

* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/testdisk/default.nix
* https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/testdisk-photorec/default.nix

Unless I'm mistaken and they do somehow differ, we should probably ditch one of those. The first listed one is also misnamed to testdisk-7.1, while it downloads 7.0.

CC respective maintainers @eelco @fgaz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67953
