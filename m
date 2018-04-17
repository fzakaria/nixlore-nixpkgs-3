From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix stdenv-native and fix rebasing on cygwin
Date: Tue, 17 Apr 2018 20:48:22 +0000
Message-ID: <38932.c382140075@nixpkgs.nixlore.dev>
In-Reply-To: <38932@nixpkgs.nixlore.dev>
References: <38932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38932#issuecomment-382140075
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat @Ericson2314 What do you think about these changes? From the commit history I see that you both are involved in these areas.

I have the rights to merge this myself, but since this affects stdenv, and stdenv affects pretty much everything else, I don't just want to push this without anyone else reviewing.

As far as I can see, it will not trigger a mass rebuild, since only the native stdenv and cygwin areas are affected. Linux and darwin are untouched.
