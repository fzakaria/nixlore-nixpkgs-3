From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Generate new R packages [help needed]
Date: Fri, 14 Oct 2016 19:56:55 +0000
Message-ID: <19532.c253904327@nixpkgs.nixlore.dev>
In-Reply-To: <19532@nixpkgs.nixlore.dev>
References: <19532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19532#issuecomment-253904327
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, if you comment out main and source it you can update just the packages
you care about plus their dependencies. That should save a lot of time.
Jeff

On Fri, Oct 14, 2016 at 12:42 PM, Jeff Johnson jefdaj@gmail.com wrote:

> I got partway through developing a script that automatically updates the
> nix expressions. It works, but requires 1) a lot of time to compile
> everything locally, 2) manual checking afterward, and 3) probably some
> fixes to jive with the current generate-r-packages.R since I haven't merged
> it in a few months. It's here though if you want to work on it:
> 
> https://gist.github.com/anonymous/a2987f3a0bc10d8f07425fce50f6ef03
> 
> I don't have time to maintain it right now but could troubleshoot a bit.
> Jeff
> 
> On Fri, Oct 14, 2016 at 11:56 AM, Peter Simons notifications@github.com
> wrote:
> 
> > I'm not on top of that. I'll be able to help you fix those issues, but I
> > can't do it all by myself.
> > 
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/19532#issuecomment-253890854, or mute
> > the thread
> > https://github.com/notifications/unsubscribe-auth/ABJH8WuTIRlCoHUDVT4jbVrNcuG5bQcQks5qz9BGgaJpZM4KWYgx
> > .
