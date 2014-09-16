From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 06:05:52 +0000
Message-ID: <4107.c55699401@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-55699401
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you disable the cert checking?
Am 16.09.2014 04:43 schrieb "Charles Strahan" notifications@github.com:

> - nix-prefetch-hg:
>   - disable SSL cert checking via --insecure flag
>     - nix-prefetch-git:
>   - disable SSL cert checking via GIT_SSL_NO_VERIFY=true
>   - print hash in base32 by default
> 
> ---
> 
> You can merge this Pull Request by running
> 
>   git pull https://github.com/cstrahan/nixpkgs fetcher-improvements
> 
> Or view, comment on, or merge it at:
> 
>   https://github.com/NixOS/nixpkgs/pull/4107
> Commit Summary
> - nix-prefetch-\* and fetch\* improvements
> 
> File Changes
> - _M_ pkgs/build-support/fetchgit/nix-prefetch-git
>   https://github.com/NixOS/nixpkgs/pull/4107/files#diff-0 (5)
> - _M_ pkgs/build-support/fetchhg/nix-prefetch-hg
>   https://github.com/NixOS/nixpkgs/pull/4107/files#diff-1 (2)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/4107.patch
> - https://github.com/NixOS/nixpkgs/pull/4107.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4107.
