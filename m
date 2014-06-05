From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python build support scripts uses bash 4 features, but stdenvNative may lack bash 4
Date: Thu, 05 Jun 2014 16:38:13 +0000
Message-ID: <2835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2835
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/development/python-modules/generic/wrap.sh` has `declare -A pythonPathsSeen=()`; older versions of bash don't have the array type.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2835
