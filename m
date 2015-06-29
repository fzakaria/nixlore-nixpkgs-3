From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Mon, 29 Jun 2015 16:41:50 +0000
Message-ID: <6221.c116755182@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-116755182
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding it but not accepting patches due to it, instead requesting
they be upstreamed?

On Mon, Jun 29, 2015, 18:38 Eelco Dolstra notifications@github.com wrote:

> @vcunat https://github.com/vcunat I wouldn't be in favor of adding musl
> support at this point because it just increases maintenance burden. My
> experience with other alternative libcs (like dietlibc, klibc, ...) is that
> you just end up with a gazillion patches to packages that then need to be
> maintained.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-116754223.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
