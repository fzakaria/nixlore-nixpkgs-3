From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia_x11_legacy304: fix evaluation on 16.03
Date: Wed, 09 Mar 2016 23:12:32 +0000
Message-ID: <13799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13799
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Fixed by upgrading, original description:

---

See also: https://github.com/NixOS/nixpkgs/commit/a90196d4cda5fac99bf60c5a254e5bc02b58e71e

nvidia-340.76-kernel-4.0.patch was removed from nvidia_x11_legacy340
54d342add8ab512c5650e1b2da25708622dd327d but is still needed for 304.

I think. CC @vcunat.

(cherry picked from commit a90196d4cda5fac99bf60c5a254e5bc02b58e71e)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13799
base-commit: 6377a295a344f36a6baef065a59fe8ec3375e63c
