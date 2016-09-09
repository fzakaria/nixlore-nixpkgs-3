From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add .overrideDerivation and .overrideAttrs to packages created with callPackages
Date: Fri, 09 Sep 2016 04:20:10 +0000
Message-ID: <18455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18455
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After I've change tomcat to `callPackages` in https://github.com/NixOS/nixpkgs/pull/18419 , I've noticed that `pkgs.tomcat8.overrideDerivation` attribute is lost. This PR is my (and @aneeshusa) vision on how to restore it.
###### Things done

[x] tested override and overrideDerivation for tomcat
[ ] tested everything else

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18455
base-commit: 9e04b57dde58c4db462bba8057e49eb071f5e5c0
