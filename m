From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Fri, 29 Jul 2016 23:54:53 +0000
Message-ID: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded one of my Macs from 10.11 to macOS 10.12 Sierra beta 3, and now all of the binaries in my `/nix` store die immediately with `Illegal Instruction: 4`. It appears this may have something to do with the minimum OS X SDK version they were compiled with.

I tried to build from scratch by running the initial Nixpkgs shell script, but the binaries included in that tarball die with the same error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17372
