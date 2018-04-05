From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Thu, 05 Apr 2018 21:55:55 +0000
Message-ID: <24717.c379088947@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-379088947
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-env` could simply be `nixpkgs-env`, part of Nixpkgs rather than Nix. That is an easy way to fix the layer violation while keeping nix simple.

:+1: That would be awesome. `nix-env` could then just manage the manifest and call configured hook (`nixpkgs-env` or whatever else) to do the actual environment building work.
