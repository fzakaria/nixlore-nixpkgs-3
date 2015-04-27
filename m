From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable channel hasn't updated in over 2 weeks
Date: Mon, 27 Apr 2015 17:12:07 +0000
Message-ID: <7589.c96743677@nixpkgs.nixlore.dev>
In-Reply-To: <7589@nixpkgs.nixlore.dev>
References: <7589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-96743677
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it would make the most sense for the installer tests not to
install them as well so as not to waste time and temporary space. It does
raise the question about putting them in the iso though, I think that's
probably a good idea for the graphical one. Maybe even the minimal.
On Apr 27, 2015 10:10 AM, "William Kennington" william@wkennington.com
wrote:

> Oh right yeah, definitely that change
> On Apr 27, 2015 10:08 AM, "Vladimír Čunát" notifications@github.com
> wrote:
> 
> > Yes, looks likely, although the glib leak must be due to something else.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/7589#issuecomment-96742589.
