From: "adithyaov" <adithyaov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use git submodules for nix packages
Date: Fri, 22 Nov 2019 23:09:14 +0000
Message-ID: <73944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73944
X-GitHub-Login: adithyaov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the `nixpkgs` repository is a little over 1 GB. If I want to make a small PR for adding a simple package, I'll have to clone the entire repository of 1 GB. Of course, this would be done only once and it's not a big deal but I wonder how scalable this is. In the future, there could be a lot more packages increasing the size of this repository. Isn't it better to use git submodules for individual packages?

It is obviously tiresome to create git repositories for each package now. But every new package from here on can be made a git submodule. All the packages currently available can slowly be shifted to their own git submodules with time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73944
