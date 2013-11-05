From: "kowey" <kowey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin gnuplot: configure --without-x
Date: Tue, 05 Nov 2013 09:07:06 +0000
Message-ID: <1166.c27756338@nixpkgs.nixlore.dev>
In-Reply-To: <1166@nixpkgs.nixlore.dev>
References: <1166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1166#issuecomment-27756338
X-GitHub-Login: kowey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a tweak to the emacs default.nix that builds emacs without X on Darwin (unless you explicitly request it).

Maybe that would work?

HomeBrew have something even nicer: they build with the native Cocoa GUI, but maybe for now just defaulting to a plain UI will be a start

-- 
http://erickow.com

On 5 November 2013 at 09:01:36, Vladimír Čunát (notifications@github.com) wrote:

> Ah, so the only thing we can do is to have a lightweight version of emacs for this purpose, or maybe it would accept a plain/different compiler (that should have much less dependencies)?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/1166#issuecomment-27756041
