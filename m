From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sage package needs old texlive
Date: Thu, 26 May 2016 21:22:03 +0000
Message-ID: <15732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15732
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sage needs texlive-core-2014, which is deprecated.
### Steps to reproduce

Run `nix-build -A sage` with modern nixpkgs (i.e. from git) 
## Technical details
- System: NixOS: 16.09.git.1ab408e (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.8479e0a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15732
