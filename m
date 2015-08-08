From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make gtk3 the default gtk
Date: Sat, 08 Aug 2015 17:46:01 +0000
Message-ID: <9164.c129020380@nixpkgs.nixlore.dev>
In-Reply-To: <9164@nixpkgs.nixlore.dev>
References: <9164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9164#issuecomment-129020380
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I was hoping for, using gtk3 where possible and gtk2 only
where needed.

On Sat, Aug 8, 2015, 06:09 Vladimír Čunát notifications@github.com wrote:

> I believe most packages shouldn't use the unversioned gtk attribute.
> Maybe for those actually supporting both, but that seems rare and often the
> expression needs other changes, so it seems better to provide "switching"
> between the two possibilities by a separate flag anyway.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9164#issuecomment-128977914.
