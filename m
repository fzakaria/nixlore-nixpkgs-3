From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.removePackagesByName: fix filter reference
Date: Thu, 17 Jan 2019 19:49:55 +0000
Message-ID: <54204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54204
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Missed lib broke hydra eval.

ref https://github.com/NixOS/nixpkgs/pull/54124/

###### Things done

Verified that gnome3 tests evaluates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54204
base-commit: 29e150d85fcacb90728af7247b9e622b0ffa6772
