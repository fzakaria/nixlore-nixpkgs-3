From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS remote builder with cross compilation
Date: Tue, 23 Apr 2019 17:53:50 +0000
Message-ID: <60101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60101
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is there an established method of using a remote builder with a cross compiler?

I am attempting to run NixOS on a Raspberry Pi using the armv7 architecture, but there is very little software built for it in Hydra so much of the configuration has to be compiled. This compilation process has now been running for three days.

Is there a way to run a builder daemon on my x86_64 system to cross compile to ARM  more quickly?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60101
