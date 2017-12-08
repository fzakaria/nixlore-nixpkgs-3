From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Move fetchFromGitHub & friends to pkgs/build-support/
Date: Fri, 08 Dec 2017 07:59:13 +0000
Message-ID: <32440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32440
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

fetchFromGitHub, fetchFromBitbucket, fetchFromSavannah, fetchFromGitLab, and fetchFromRepoOrCz are currently implemented directly in all-packages.nix, which is a bit messy.  It would be better for them to exist where the rest of the fetch* family of functions live, in pkgs/build-support.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32440
