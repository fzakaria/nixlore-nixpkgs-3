From: "mz-pdm" <mz-pdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python selinux not in Python path
Date: Wed, 09 Mar 2016 08:22:26 +0000
Message-ID: <13787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13787
X-GitHub-Login: mz-pdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- System: 15.09.1113.23395c4 (Dingo) (applies to nixos-unstable as well)
- Nix version: nix-env (Nix) 1.10 (applies to nixos-unstable as well)
- Nixpkgs version: "15.09.1113.23395c4" (applies to nixos-unstable as well)
## Describe your issue here

While `libselinux' builds working Python bindings for Python, they are not
accessible in Python interpreters.
### Expected result

When I try to `import selinux' in Python interpreters, it imports the module.
### Actual result

When I try to `import selinux' in a Python interpreter, I get
"ImportError: No module named selinux".
### Steps to reproduce
- Run `python'.
- Type `import selinux' and press Enter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13787
