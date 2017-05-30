From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub module: Add support for scaleable menu fonts
Date: Tue, 30 May 2017 03:59:26 +0000
Message-ID: <26227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26227
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default grub font is too small to be legible on some hidpi displays. This makes it possible to specify a TrueType or OpenType font at any point size, and it will automatically be converted to the format the Grub uses.  If `font` is left blank, the default is to continue using the normal grub default as before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26227
base-commit: a908ad6fd342836cbf8d2670f6bf62dda31f956e
