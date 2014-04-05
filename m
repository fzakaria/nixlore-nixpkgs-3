From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Windows/OS X cross builds, a few more fixes
Date: Sat, 05 Apr 2014 18:34:24 +0000
Message-ID: <2087.c39646847@nixpkgs.nixlore.dev>
In-Reply-To: <2087@nixpkgs.nixlore.dev>
References: <2087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2087#issuecomment-39646847
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO the default of not having static is a good one, as pretty much all potential issues with dynamic linking are fixed by nix in general. But if you need static libraries for a particular use case I see no problem having an option for it.
