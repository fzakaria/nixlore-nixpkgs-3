From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It doesn't seem to be documented that arguments of stdenv.mkDerivation are passed to build scripts as Bash variables
Date: Wed, 10 Oct 2018 21:02:56 +0000
Message-ID: <48178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48178
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arguments of `stdenv.mkDerivation` (more precisely, the attributes of the attribute set it takes as argument) are passed into build scripts as Bash variables, right? I've looked through [the documentation for `stdenv.mkDerivation`](https://nixos.org/nixpkgs/manual/#chap-stdenv) and I don't see this documented.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48178
