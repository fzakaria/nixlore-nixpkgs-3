From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: .github/CONTRIBUTING.md has a broken link
Date: Fri, 23 Sep 2016 23:46:18 +0000
Message-ID: <18901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18901
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The link to the Submitting Changes was returning 404
### Steps to reproduce

Click on the link in the last sentence in CONTRIBUTING.md:
See the nixpkgs manual for more details on how to Submit changes to nixpkgs.
## Technical details

The link is pointing at a page in hydra which doesn't exist, fixed by pointing to the manual
https://nixos.org/nixpkgs/manual/#chap-submitting-changes
- System: NixOS: 16.09beta264.aadcffc (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18901
