From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Push linux kernel forward
Date: Mon, 20 Jan 2014 02:02:10 +0000
Message-ID: <1553.c32729672@nixpkgs.nixlore.dev>
In-Reply-To: <1553@nixpkgs.nixlore.dev>
References: <1553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1553#issuecomment-32729672
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't add rc kernels to nixpkgs. Linux 3.13 should be released
very soon anyway.

On Sun, Jan 19, 2014 at 05:25:43PM -0800, William A. Kennington III wrote:

> You can merge this Pull Request by running:
> 
>   git pull https://github.com/wkennington/nixpkgs master.kernel
> 
> Or you can view, comment on it, or merge it online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/1553
> 
> -- Commit Summary --
> - linux: Update from 3.12.7 -&gt; 3.12.8
> - linux: Add kernel 3.13-rc8
> 
> -- File Changes --
> 
> ```
> M pkgs/os-specific/linux/kernel/linux-3.12.nix (4)
> A pkgs/os-specific/linux/kernel/linux-3.13.nix (16)
> M pkgs/top-level/all-packages.nix (14)
> ```
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/1553.patch
> https://github.com/NixOS/nixpkgs/pull/1553.diff
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/1553
