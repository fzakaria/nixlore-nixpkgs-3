From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive.combine: patch paths into texmf.cnf instead of environment variables
Date: Tue, 02 Feb 2016 14:41:27 +0000
Message-ID: <12768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12768
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done while working on https://github.com/NixOS/nixpkgs/pull/12368#issuecomment-178462343 because I've started fixing the wrong error ~_^.  It started from wondering why does it try to install to `/nix/texmf-local` to looking through `kpathsea` source to this -- now `kpsewhich` should also expand variables more correctly.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12768
base-commit: b90f0116cd9581ba713cb58a5d51e5cc537795b3
