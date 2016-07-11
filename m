From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace unrar with unarchiver
Date: Mon, 11 Jul 2016 21:47:41 +0000
Message-ID: <16868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16868
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs ships with unrar. Unrar is not free software because the unrar license forbids reverse engineering of the rar compression algorithm.

Until recently, no other software was able to uncompress RAR v2.9+ formats. (Edit: 7z can uncompress RAR files.)

Since May 2016, TheUnarchiver supports RAR v5 files [1]. So now the command-line tool `unar` can be used instead of `unrar`.

Other distros such as Debian already ship `unar` [2].

[1] http://unarchiver.c3.cx/formats
[2] https://packages.debian.org/jessie/unar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16868
