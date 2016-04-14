From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.numpy: f2py script missing
Date: Thu, 14 Apr 2016 13:43:17 +0000
Message-ID: <14692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14692
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The f2py script is missing in the package. It should be in the bin directory.
### Steps to reproduce

Install python2.7-numpy package and try to launch the "f2py" command.
If I take a "f2py" script from an OS (for example redhat 6.3), and adapt the shebang to the nix python package, it works fine. So only the script is missing, everything else is ok (the f2py python module is ok).
## Technical details
- System: RHEL 6.3
- Nix version: 1.11.1
- Nixpkgs version: 16.03pre-git

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14692
