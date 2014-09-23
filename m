From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] new Go support function 'buildGoPackage'
Date: Tue, 23 Sep 2014 07:06:55 +0000
Message-ID: <4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4222
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is for a new language-specific build funtion for Go.

I have some practical package expressions that use this fuction that I can append to the PR as well.
Also, I have a script that spits out basic expressions for building a Go package using only a Go import line, but I'm going to wait to do some more testing first.

This will take care of https://github.com/NixOS/nixpkgs/issues/3080.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4222
base-commit: 59d1d46088e7eea23012a966acde7a055c6955d0
