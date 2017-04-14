From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc manual is not available
Date: Fri, 14 Apr 2017 10:09:33 +0000
Message-ID: <24893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24893
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It is not possible to use the glibc manual with info.

## Technical details
The make target info builds the manual, but it is not called.

## Workaround
Download info files from https://www.gnu.org/software/libc/manual/ and install it by our own.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24893
