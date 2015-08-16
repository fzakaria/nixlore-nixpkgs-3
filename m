From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools spams the logs
Date: Sun, 16 Aug 2015 14:14:25 +0000
Message-ID: <9262.c131554788@nixpkgs.nixlore.dev>
In-Reply-To: <9262@nixpkgs.nixlore.dev>
References: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-131554788
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, just creating /etc/release with the LSB keys might make it work
without patch, it checks that for Solaris

On Sun, Aug 16, 2015, 16:12 Wout Mertens wout.mertens@gmail.com wrote:

> Yeah, that seems the least work…
> 
> On Sun, Aug 16, 2015, 00:17 Arseniy Seroka notifications@github.com
> wrote:
> 
> > So you suggest to create /etc/nixos-release and patch for open-vm-tools?
> > Hmm, sounds good.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-131456460.
> > 
> > ## 
> 
> Wout.
> (typed on mobile, excuse terseness)
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
