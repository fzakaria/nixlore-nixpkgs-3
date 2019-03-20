From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-6.1.5.2 is broken (fails to open any files)
Date: Wed, 20 Mar 2019 12:05:09 +0000
Message-ID: <57957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57957
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After updating 'libreoffice-6.1.4.2' to 'libreoffice-6.1.5.2' it failed to open all ODT documents I've tried, claiming that they don't exist.

I've reverted to previous version (6.1.4.2) and it opens the same files without issue.

### Steps to reproduce
1. Update to libreoffice-6.1.5.2
2. Try to open an ODT document


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.1-gentoo, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(zetok): `"nixpkgs-19.09pre173147.03050e9749e"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/home/zetok/.nix-defexpr/channels/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57957
