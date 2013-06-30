From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCC versions to keep
Date: Sun, 30 Jun 2013 21:03:55 +0000
Message-ID: <699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/699
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been fixing some older gcc versions on stdenv-updates, but do we really need so many of them? Most don't have any explicit reference anywhere (also holds for gcj, gnat, gfortran).

The default is 4.8 there and I'm sure some others do have use cases, but it seems to me that it's unlikely to be so for all of them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/699
