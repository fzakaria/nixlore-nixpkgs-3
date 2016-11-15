From: "jazmit" <jazmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix purescript_0_10_1 package, fixes #20240
Date: Tue, 15 Nov 2016 23:29:00 +0000
Message-ID: <20452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20452
X-GitHub-Login: jazmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
purescript_0_10_1 package was broken because of failing tests as per #20240 

###### Things done
Tested using nixos-rebuild switch -I

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20452
base-commit: a4cd6f137829ddb6af790fcf5b4c7bd43837fef1
