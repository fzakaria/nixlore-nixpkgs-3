From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Thu, 27 Apr 2017 22:46:38 +0000
Message-ID: <22599.c297859902@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-297859902
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to provide an additional point of view on what gap the wiki could actually be filling: besides the cookbook format that shows different possible ways of doing things, I think there's a gap in our documentation. We have:

- The NixOS manual, which is primarily a *user's* guide to NixOS and its (mostly) system-wide configuration options
- The Nixpkgs manual, which is a *packager's* guide to nixpkgs and the machinery that's in place, particularly for creating new packages.

What these two do not cover very well is a *user's* guide to the intended usage patterns in nixpkgs, as I noticed while working on #25274: I don't see any obvious place to document how the package should be used by users. Some stuff that's more applicable to users than to packagers (e.g. docs on the vim configuration machinery, most of the "Package Notes" section, overlays) lives in the nixpkgs manual, but it feels out of place amongst the largely more technically detailed packaging information and under the title "Nixpkgs Contributor's Guide".

Just my two cents.
