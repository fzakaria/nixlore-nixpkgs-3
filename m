From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdevil: patch to build on darwin
Date: Mon, 23 Mar 2015 21:17:38 +0000
Message-ID: <6959.c85201528@nixpkgs.nixlore.dev>
In-Reply-To: <6959@nixpkgs.nixlore.dev>
References: <6959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6959#issuecomment-85201528
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does this mean from Travis:

```
From https://github.com/NixOS/nixpkgs
 * branch            master     -> FETCH_HEAD
 * [new branch]      master     -> origin/master
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
error: attribute ‘gcc’ missing, at "/home/travis/.nox/nixpkgs/pkgs/build-support/cc-wrapper/default.nix":174:38
(use ‘--show-trace’ to show detailed location information)
```
