From: "zackp30" <zackp30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriding NixOS option definitions with my own
Date: Sat, 18 Jun 2016 14:32:54 +0000
Message-ID: <16311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16311
X-GitHub-Login: zackp30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sorry if this is in the wrong place.

I would like to override, for example, the file containing defining `services.sshd` (and all suboptions) with my own.

Basically, `services.sshd` and all suboptions would use my NixOS module (`zack-sshd`, for example), instead of the built-in Nixpkgs one.
### Steps to reproduce

[Not relevant]
## Technical details
- System: 16.09pre85363.886c03a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85363.886c03a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16311
