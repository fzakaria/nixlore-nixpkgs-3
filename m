From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R should not depend on TexLive by default
Date: Sun, 01 Dec 2013 16:42:15 +0000
Message-ID: <1311.c29577102@nixpkgs.nixlore.dev>
In-Reply-To: <1311@nixpkgs.nixlore.dev>
References: <1311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1311#issuecomment-29577102
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's possible to create a second derivation just for the
documentation? I wouldn't want to pull in Texlive just for documentation
either.

On Sun, Dec 1, 2013 at 4:57 PM, Peter Simons notifications@github.comwrote:

> Well, TeX is required to build the reference documentation and tutorials
> for various modules included in R. Personally, I would not want to use R
> without having those available.
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1311#issuecomment-29576194
> .
