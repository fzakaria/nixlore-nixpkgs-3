From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitFull package lacks dependencies for less/ssh
Date: Mon, 09 May 2016 15:13:06 +0000
Message-ID: <15324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15324
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when entering a pure shell featuring gitFull, i expected push to ssh and git diff to work
however both openssh and less where missing from the env and git
## Technical details
- System: nixos-version = 16.03.733.74139a6 (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15324
