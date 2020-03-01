From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sun, 01 Mar 2020 10:49:29 +0000
Message-ID: <68115.c593082613@nixpkgs.nixlore.dev>
In-Reply-To: <68115@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#issuecomment-593082613
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the current state of
> 
> ```diff
> +    checkInputs = [ pkgs.cairo ];
> +    doCheck = false;
> ```
> 
> the PR has no sense.
> 
> Build is not broken on `master`, the check is just skipped due to missing `cairo`.

I was mainly trying to add visibility to the fact that the package is broken. Would you advise removing `doCheck = false;` in that case?
