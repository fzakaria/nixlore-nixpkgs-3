From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make sure unique packages have proper name
Date: Mon, 22 Apr 2019 04:20:13 +0000
Message-ID: <60006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60006
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Repology lists out some packages that are only available in Nixpkgs. In some cases, that is just because we are the only , which is good. But in other cases, this is because the name used is just incorrect. As a result, we don't get the update information from upstream and can end up having out of date packages.

https://repology.org/projects/?inrepo=nix_unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60006
