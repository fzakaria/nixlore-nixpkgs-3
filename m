From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide ghcHEAD which is actually closer to HEAD
Date: Mon, 28 Apr 2014 06:25:53 +0000
Message-ID: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the ghcHEAD package is from March and over a month old package can hardly be called HEAD. It's older than the latest stable release!

I'm currently looking for a place where a source tarball for newer version but I thought I'd open up an issue in case someone has one already.

Honestly, the package should pull from git but I don't think nix is able to do that at the moment: we need to know the exact version and SHA ahead of time, right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2428
