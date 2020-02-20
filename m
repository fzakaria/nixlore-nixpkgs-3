From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMD Optimization compiler aocc
Date: Thu, 20 Feb 2020 12:57:19 +0000
Message-ID: <80626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80626
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
The AOCC compiler system is a high performance, production quality code generation tool. 
Tuned for AMD Family 17h processors
Machine dependent optimizations for better performance in AMD EPYC 7xx2-series 

I already started packaging it but I hit a wall in how to make the compiler recognize the path to libraries like libc and c stdlib. My code is here:
https://github.com/Luis-Hebendanz/nixpkgs/blob/aocc/pkgs/development/compilers/aocc/aocc/default.nix

I would be grateful if someone can nudge me in the right direction.

**Metadata**
* homepage URL: https://developer.amd.com/amd-aocc/
* source URL:
* license: proprietary
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80626
