From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove patches from mainline mutt
Date: Fri, 08 Jul 2016 18:47:52 +0000
Message-ID: <16802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16802
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We already carry `neomutt` which is `mutt` with patches. The project provides a mechanism to enable or disable particular patches (although we do not enable it in the nix file). Can we cleanup the mainline `mutt` package so that it does not contain external patches? Currently, it offers no option to choose different patch sets, and in this sense it is equivalent to `neomutt` package. If we can remove the patches, we can also update the `mutt` package faster.  (See also #16772)
### Steps to reproduce
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16802
