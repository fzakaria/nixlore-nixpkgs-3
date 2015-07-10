From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rollup GCC toolchains outside of pkgs.gcc
Date: Fri, 10 Jul 2015 09:57:54 +0000
Message-ID: <8735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8735
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other toolchains such as gcj, gfortran, gccgo which are still pinned to gcc4.8 versions even though we are using gcc4.9 for gcc. We should bring these into line with the major version of gcc we are using.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8735
