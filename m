From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CRAN packages have no description
Date: Sun, 05 Jan 2020 23:11:42 +0000
Message-ID: <76999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76999
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

All rPackages from `cran-packages.nix` missing a `description` and `longDescription`.

https://nixos.org/nixos/packages.html?channel=nixos-19.09&query=rPackages

The CRAN website provides a description, but it's sometimes very long.

For example:

[fortunes](https://cran.r-project.org/web/packages/fortunes/index.html): "A collection of fortunes from the R community." (perfect for `description`)
[abc](https://cran.r-project.org/web/packages/abc/index.html): "Implements several ABC algorithms for performing parameter estimation, model selection, and goodness-of-fit. Cross-validation tools are also available for measuring the accuracy of ABC estimates, and to calculate the misclassification probabilities of different models." (very long, maybe OK for `longDescription`. maye split by '.' and use the first sentence for `description`? might be better than nothing)

Perfect would be if they provide a short and long description as structured data.

cc @jabranham

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76999
