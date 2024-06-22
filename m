From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sat, 22 Jun 2024 01:07:39 +0000
Message-ID: <41340.c2183635746@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-2183635746
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A workaround for [#41340 (comment)](https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-2171931982) that is to set
> 
> ```
> __propagatePkgConfigDepends = false;
> ```

Any idea how to do this with `haskell-flake`?
