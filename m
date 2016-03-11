From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [closure-size] Fix evaluation errors on Darwin
Date: Fri, 11 Mar 2016 16:34:11 +0000
Message-ID: <13840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13840
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat This fixes all the Darwin evaluation errors on closure-size. Could you take a quick look to see if this is correct? There is a change in `stdenv`. I don't believe it's a mass-rebuild because it shouldn't change the hash, but I thought you should take a look first.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13840
base-commit: cd5e923f550950fa85ec409cc992460032ddd684
