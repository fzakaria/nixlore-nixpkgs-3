From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] r-modules: Updated according to procedure in README (BROKEN)
Date: Wed, 22 Feb 2017 04:59:42 +0000
Message-ID: <23070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23070
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to have newer versions of R modules available via nixpkgs. Just now I am developing in Rstudio on OSX and having trouble deploying with nix due to older versions of dplyr etc.

I ran the package updater script and this is the result. It doesn't seem to work though? I am wondering about the who/when/how of updating R modules in nixpkgs to their latest versions.

Here is the error (mentioned in the commit text):

```
    $ nix-build test-evaluation.nix
    error: attribute ‘BNSP’ missing, at /home/luke/git/nixpkgs/pkgs/development/r-modules/default.nix:83:8
    (use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23070
base-commit: 27d4f8c717ecdd57613f7566b63e94be20d335b6
