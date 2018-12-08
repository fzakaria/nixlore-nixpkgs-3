From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Link to texlive-poppler-0.64.patch is broken
Date: Sat, 08 Dec 2018 09:42:34 +0000
Message-ID: <51722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51722
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/819aded337a388ae4c06ae91ce8545d8c99e24fb/pkgs/tools/typesetting/tex/texlive/bin.nix#L32

This patch is needed to build texlive but the patch can't be downloaded. It doesn't seem to be there in the Arch Linux repo anymore.

I found the desired file at a different URL here:

https://gitea.artixlinux.org/artix/packages/src/commit/acdfe3e339675acb288f82b3dce33d82924fd1cc/texlive-bin/trunk/texlive-poppler-0.64.patch

We probably need to find/create a reliable place to download this patch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51722
