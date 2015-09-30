From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jackmix: add to nixpkgs
Date: Wed, 30 Sep 2015 12:10:38 +0000
Message-ID: <10152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10152
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first real nix package.

One question (also in the source): jack needs libuuid, thus all packages compiling against it also need libuuid (for the headers). So shouldn't libuuid be a propagatedBuildInput for jack[12] instead of a buildInput?

Thanks to @garbas and the devops-sprint in Halle;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10152
base-commit: 0e5458edace6fa066eadbf16934c0596adf7f84c
