From: "stepcut" <stepcut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbpm: tell config.mk where to find JPEGLIB and JPEGHDR_DIR or jpegtopnm and friends will not be built
Date: Wed, 28 Dec 2016 18:57:25 +0000
Message-ID: <21473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21473
X-GitHub-Login: stepcut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `netpbm` was not providing tools like `jpegtopnm`. I copied the existing hack for `libtiff` and modified it for `libjpeg` and the missing tools are now being built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21473
base-commit: 5ac7da93760905148581a543fdb24ce376b69441
