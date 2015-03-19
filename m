From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [xmonad] Update to latest xmonad
Date: Thu, 19 Mar 2015 11:48:31 +0000
Message-ID: <6890.c83521725@nixpkgs.nixlore.dev>
In-Reply-To: <6890@nixpkgs.nixlore.dev>
References: <6890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6890#issuecomment-83521725
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this makes complete sense now.
Thanks a lot for clarifying.

So i believe there is nothing to do but wait then ;)

On Thu, 19 Mar 2015 12:28 joachifm notifications@github.com wrote:

> The xmonad window manager module refers to xmonad-with-packages, which in
> turn refers to applications/window-manager/xmonad/wrapper.nix, which is
> parameterised over ghcWithPackages. As far as I can tell, xmonad uses
> ghcWithPackages from the NG branch, which means xmonad will get updated
> automatically when the NG package set is re-generated from Hackage. @peti
> https://github.com/peti will know the actual answer, I think.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6890#issuecomment-83518363.
