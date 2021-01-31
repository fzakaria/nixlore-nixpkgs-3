From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.XMLParser: cross compilation is broken
Date: Sun, 31 Jan 2021 17:54:29 +0000
Message-ID: <73011.c770421755@nixpkgs.nixlore.dev>
In-Reply-To: <73011@nixpkgs.nixlore.dev>
References: <73011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73011#issuecomment-770421755
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This conversation is missing pieces due to GitHub removing all interactions by former user @volth. Luckily I had mail notifications enabled on that time, so here are the missing pieces:

> volth: BTW, `HTTP::Daemon` is stuck to `6.01` and not updated for the same reason, the newer versions fail to cross-compile.                                                                                                                                                        
So, undoing of `XMLParser: 2.44 -> 2.46` is good to

> volth: `XML::Parser` is back to `2.44` as part of https://github.com/NixOS/nixpkgs/pull/73954                                                                                                                                                                                       
so, this issue could be closed (for some reason it was not closed automatically, probably because of merging to `staging` instead of `master`).

#73954 is itself unavailable due to the same reasons, but it was essentially a Perl packages mass upgrade (and a downgrade for XMLParser apparently).

So yes, this issue once was resolved.
