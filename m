From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No error in callHackageDirect when sha256 and ver mismatch
Date: Tue, 14 Apr 2020 16:56:58 +0000
Message-ID: <85237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85237
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you have `haskell-lsp-types.ver == "0.20.0.0"` but you give it `haskell-lsp-types` version 0.21.0.1 sha256 version `0.20.0.0` will be used.

**To Reproduce** (TODO)
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**

An error should be thrown if the version of the package doesn't match `ver`

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85237
