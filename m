From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 00:10:48 +0000
Message-ID: <18800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18800
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently vim_configurable is version 7.4.826 where as vim is now 8.0005.
### Steps to reproduce

$ nix-env -f /path/to/nixpkgs -i vim_configurable
$ vim --version
VIM - Vi IMproved 7.4 (2013 Aug 10, compiled Jan  1 1970 00:00:01)
Included patches: 1-826
...
## Technical details

Updated version and sha256 in nixpkgs/**/vim/configurable.nix to be identical to
that in nixpkgs/**/vim/default.nix
- System: (NixOS: 16.09beta264.aadcffc (Flounder))
- Nix version: (nix-env (Nix) 1.11.4)
- Nixpkgs version: (17.03pre-git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18800
