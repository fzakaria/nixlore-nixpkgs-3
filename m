From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R library tikzDevice cannot create metrics dictionary
Date: Fri, 01 Apr 2016 12:54:38 +0000
Message-ID: <14303.c204388469@nixpkgs.nixlore.dev>
In-Reply-To: <14303@nixpkgs.nixlore.dev>
References: <14303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14303#issuecomment-204388469
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tikzDevice depends on [`texlive.combined.scheme-medium`](https://github.com/NixOS/nixpkgs/blob/a225a650bf8659ee30c535d8160f3f5288284837/pkgs/development/r-modules/default.nix#L394). I don't know why it doesn't just use that environment.
