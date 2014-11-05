From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZFS improvements
Date: Wed, 05 Nov 2014 12:23:46 +0000
Message-ID: <4807.c61799515@nixpkgs.nixlore.dev>
In-Reply-To: <4807@nixpkgs.nixlore.dev>
References: <4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4807#issuecomment-61799515
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding stdenv, I'm surprised that adding an attribute (function) to it
would cause a world rebuild, is that really the case?

On Wed Nov 05 2014 at 12:40:26 PM Domen Kožar notifications@github.com
wrote:

> Note: this PR is required to fix tests on nixos-combined job. cc @edolstra
> https://github.com/edolstra
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4807#issuecomment-61795183.
