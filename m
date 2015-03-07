From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphics state is broken after resume from suspend-to-RAM
Date: Sat, 07 Mar 2015 17:23:29 +0000
Message-ID: <6692.c77699335@nixpkgs.nixlore.dev>
In-Reply-To: <6692@nixpkgs.nixlore.dev>
References: <6692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6692#issuecomment-77699335
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an integrated intel gpu (Intel HD Graphics 5500). Setting `services.xserver.videoDrivers` does not fix the issue - it looks like `"intel"` is in the default list, so it was probably being used already.

I don't see anything relevant in the X logs. Here is an example
https://gist.github.com/anderspapitto/a5d1e6207226634b3137

@vcunat it seems like that error has been seen related to similar issues. I'll try following this discussion
http://markmail.org/thread/nnibszsh3pcca7gg#query:+page:1+mid:jaiyfhwxzhp52loa+state:results
