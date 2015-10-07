From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OS X 10.11 (El Capitan) linker error for CoreFoundation
Date: Wed, 07 Oct 2015 19:18:22 +0000
Message-ID: <10263.c146300925@nixpkgs.nixlore.dev>
In-Reply-To: <10263@nixpkgs.nixlore.dev>
References: <10263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10263#issuecomment-146300925
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no easy/clean fix at the moment, unfortunately.

In my fork, the 'elcap' branch (https://github.com/dhess/nixpkgs/tree/elcap) works for me on 10.11. It's about a week behind upstream/master but I'm working on getting it up to date as I write this. I don't necessarily recommend that you use it in its entirety, but you could diff it against upstream/master to see what I've changed, anyway, or just look for 'dhess' in the commit log.
