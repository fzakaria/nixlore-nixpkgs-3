From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx recommends mainline as default branch
Date: Thu, 05 Jan 2017 00:59:10 +0000
Message-ID: <21665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21665
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [this source](http://serverfault.com/questions/715049/what-s-the-difference-between-the-mainline-and-stable-branches-of-nginx), the nginx team recommends that people use the `mainline` branch of nginx unless `stable` is needed. In nixpkgs, [`nginx` is set to use the `stable` branch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L10304), and this is the default version of Nginx used in nixpkgs. Should we switch it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21665
