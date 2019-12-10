From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP 7.4 zip extension missing
Date: Tue, 10 Dec 2019 08:30:15 +0000
Message-ID: <75427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75427
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Loading composer repositories with package information
Updating dependencies (including require-dev)
Your requirements could not be resolved to an installable set of packages.

  Problem 1
    - shopware/platform dev-master requires ext-zip * -> the requested PHP extension zip is missing from your system.
    - shopware/platform dev-master requires ext-zip * -> the requested PHP extension zip is missing from your system.
    - shopware/platform dev-master requires ext-zip * -> the requested PHP extension zip is missing from your system.
    - Installation request for shopware/platform dev-master -> satisfiable by shopware/platform[dev-master].


**To Reproduce**
Steps to reproduce the behavior:
1. Install symfony using php74Packages.comoser

**Expected behavior**
Just works like in other versions

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: php74 php74Packages.composer
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75427
