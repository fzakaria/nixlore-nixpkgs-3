From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Nightly 40.0.2 segmentation errors
Date: Thu, 20 Aug 2015 22:17:11 +0000
Message-ID: <9368.c133195752@nixpkgs.nixlore.dev>
In-Reply-To: <9368@nixpkgs.nixlore.dev>
References: <9368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133195752
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I reverted all of my changes and it is still reliably crashing under
similar circumstances. Maybe this is a bug in 40.0?

On Thu, Aug 20, 2015, 13:59 William Kennington william@wkennington.com
wrote:

> Unsure but it looks like they are going to bundle it soon. Anyway I
> disabled jemalloc and I'm still segfaulting in similar ways to the above
> post.
> 
> On Thu, Aug 20, 2015, 11:12 Eelco Dolstra notifications@github.com
> wrote:
> 
> > Then why doesn't Mozilla enable it by default? There must be a reason...
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/9368#issuecomment-133104632.
