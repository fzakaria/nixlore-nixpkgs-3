From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 17:06:17 +0000
Message-ID: <48843.rc227482788@nixpkgs.nixlore.dev>
In-Reply-To: <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev> <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#discussion_r227482788
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rng-tools/default.nix b/pkgs/tools/security/rng-tools/default.nix
> @@ -1,24 +1,47 @@
> [...]
>  
>    meta = {
>      description = "A random number generator daemon";
> -
> -    homepage = https://sourceforge.net/projects/gkernel;
> -
> +    homepage = https://github.com/nhorman/rng-tools;
>      license = stdenv.lib.licenses.gpl2;

(nitpick) Might be `gpl2Plus` since all the source files seems to include the following header:

```
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
```

But really not a blocker :smile_cat:
