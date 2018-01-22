From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia: wrong compiler?
Date: Mon, 22 Jan 2018 09:15:40 +0000
Message-ID: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The issue is described here: https://discourse.julialang.org/t/julia-script-segfault-on-errors/8484
Short: an error in a running a script causes a segfault instead of reporting the error. The hypothesis is a compiler mismatch


### Steps to reproduce
just run a script containing any kind of error in julia 0.6


@raskin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34135
