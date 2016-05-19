From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot start Dropbox due to missing libXert
Date: Thu, 19 May 2016 09:27:33 +0000
Message-ID: <15356.c220273171@nixpkgs.nixlore.dev>
In-Reply-To: <15356@nixpkgs.nixlore.dev>
References: <15356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-220273171
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it crashes, when it auto updates itself. We need to find a way to
disable dropbox auto updates. I just lost my hopes with dropbox, it's ugly
piece of software, just run it in docker or something.

V čet., 19. maj 2016 11:11 je oseba Oliver Charles notifications@github.com
napisala:

> Turns out I didn't find the problem, just made progress. If I remove
> ~/.dropbox-dist dropbox does launch, sync, and then crashes in the same
> way as before :(
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/15356#issuecomment-220269622
