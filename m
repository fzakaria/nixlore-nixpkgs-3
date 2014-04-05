From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Windows/OS X cross builds, a few more fixes
Date: Sat, 05 Apr 2014 19:02:35 +0000
Message-ID: <2087.c39647694@nixpkgs.nixlore.dev>
In-Reply-To: <2087@nixpkgs.nixlore.dev>
References: <2087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2087#issuecomment-39647694
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig it's ready for merge, it goes into your crossdev branch
On Apr 5, 2014 8:34 PM, "Shea Levy" notifications@github.com wrote:

> IMO the default of not having static is a good one, as pretty much all
> potential issues with dynamic linking are fixed by nix in general. But if
> you need static libraries for a particular use case I see no problem having
> an option for it.
> 
> ## 
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/2087#issuecomment-39646847
> .
