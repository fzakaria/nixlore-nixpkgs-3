From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multimarkdown has incomplete closure
Date: Sat, 20 Aug 2016 11:32:43 +0000
Message-ID: <17863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17863
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

mmd2pdf complains that latexmk is missing. It looks like a bad closure
### Steps to reproduce

```
nix-env -i multimarkdown
mmd2pdf anything.md
```

cries out

```
$HOME/.nix-profile/bin/mmd2pdf: line 54: latexmk: command not found
It doesn't appear that latexmk is installed properly.
Be sure you have a working LaTeX installation.
```
## Technical details
- System: Ubuntu 16.04.1 LTS
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre88706.b8e215f"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17863
