From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accelio: fix i686-linux build
Date: Mon, 31 Aug 2015 03:57:17 +0000
Message-ID: <9570.c136245882@nixpkgs.nixlore.dev>
In-Reply-To: <9570@nixpkgs.nixlore.dev>
References: <9570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9570#issuecomment-136245882
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this patch not included upstream? I'm building accelio fine on gcc5 so
I'm not sure why all of this is needed.

On Sun, Aug 30, 2015, 20:55 Daniel Fox Franke notifications@github.com
wrote:

>    -
> 
>    Compile with gcc5 to avoid the compiler bug described in
>    https://gcc.gnu.org/ml/gcc-patches/2014-05/msg02560.html
>    -
> 
>    Add a patch to fix the many incorrect printf format specifiers and
>    other sloppy type conversions that gcc5 catches and warns on (erroring out
>    due to -Werror).
> 
> ## cc @wkennington https://github.com/wkennington
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/9570
> Commit Summary
> - accelio: fix i686-linux build
> 
> File Changes
> - _M_ pkgs/development/libraries/accelio/default.nix
>   https://github.com/NixOS/nixpkgs/pull/9570/files#diff-0 (2)
> - _A_ pkgs/development/libraries/accelio/fix-printfs.patch
>   https://github.com/NixOS/nixpkgs/pull/9570/files#diff-1 (599)
> - _M_ pkgs/top-level/all-packages.nix
>   https://github.com/NixOS/nixpkgs/pull/9570/files#diff-2 (2)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/9570.patch
> - https://github.com/NixOS/nixpkgs/pull/9570.diff
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9570.
