From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for '/nix/store/.../...-hg-archive.drv' failed
Date: Wed, 08 Apr 2020 13:32:42 +0000
Message-ID: <84710.c610961919@nixpkgs.nixlore.dev>
In-Reply-To: <84710@nixpkgs.nixlore.dev>
References: <84710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84710#issuecomment-610961919
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce
```
nix-build . -A emacsPackages.openwith
```
affects release-20.03 as well
