From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coreutils: fix on Darwin
Date: Mon, 04 Sep 2017 16:07:19 +0000
Message-ID: <28980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28980
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix coreutils after it got upgraded to 8.28. Needs porting to 17.09.

I'm currently running a bootstrap build on 10.12 and 10.13 so don't merge until this is known to work on both, but I don't expect anything to break.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28980
base-commit: 7483832263c60d01a38dc506cc3bbe2364c6666d
