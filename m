From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: Minor improvements to ARM image expressions
Date: Sat, 24 Oct 2015 23:10:28 +0000
Message-ID: <10586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10586
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `linuxPackages_latest` in ARMv7 image
  - 4.2 is out now, which includes the pcDuino3 Nano DTB (which was the original reason to use `linuxPackages_testing`).
- Don't disable manual in installation images
  - The manual now evaluates correctly due to other manual improvements.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10586
base-commit: bf1d8f0b7508b740e7c1a60e1df13158f2f3918b
