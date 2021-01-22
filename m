From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox is slower than firefox-bin
Date: Fri, 22 Jan 2021 16:59:06 +0000
Message-ID: <76484.c765553361@nixpkgs.nixlore.dev>
In-Reply-To: <76484@nixpkgs.nixlore.dev>
References: <76484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-765553361
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I take that those who keep Firefox up to date rely on using the updateScript feature

I can only speak for myself, but for the updates I did, I did used that.

Firefox is without an official maintainer (besides @edolstra, whose last commit in the package was in 2019). IMO the package is quite a mess with too many features already, e.g. the long broken, but still in there, darwin support or pipewire, which works, but which I cannot test.

Which isn't to say that I'm against this, actually I'd like for Firefox to perform better, but someone should really do some spring cleaning and throw away all that unused and broken stuff, before we add more things in there.
