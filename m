From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: 67.0.4 -> 68.0, firefox-esr: 60.7.2esr -> 68.0esr, rust-cbindgen: 0.8.3 -> 0.8.7
Date: Sun, 14 Jul 2019 21:06:36 +0000
Message-ID: <64733.c511235407@nixpkgs.nixlore.dev>
In-Reply-To: <64733@nixpkgs.nixlore.dev>
References: <64733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64733#issuecomment-511235407
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth
> please keep firefox-esr 60, and just add 68
>     1. post-60 firefoxes have trouble to build for 32-bit platforms
>     2. even for 64-bit platforms: there are plugins which require legacy firefox (examples can be found here in the issues)

I agree. I made those changes and a few other tiny nitpicks and opened another PR since I could not update this PR.

@taku0 thank you for looking into this, appreciate your work. :+1: I incorporated my feedback into the new PR #64742. Still building all of the versions. Given this update fixes a bunch of security issues merging to master is usually fine.
