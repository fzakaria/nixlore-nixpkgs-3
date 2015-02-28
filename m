From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lirc: upgraded to 0.9.2a
Date: Sat, 28 Feb 2015 17:02:06 +0000
Message-ID: <6608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6608
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An attempt to solve the problems mentioned in #6050. From ArchLinux repo I gathered that the patch wasn't needed anymore. In addition lirc now needs pkgconfig and x11. Python3 is used during the build phase.

I got everything compiled. Testing lirc gave a bit of trouble. I had the same trouble with lirc on the stable channel. I probably don't know how lirc works on a laptop (I only have it running on a non-nix raspberry pi).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6608
base-commit: 66dc6872ce06e9a6f2b629a9fc63a71de175b28e
